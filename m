From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 12:12:11 +0000
Message-ID: <77800.c576247739@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576247739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With moonjit, I'm still a bit unsure in what way the integration with OpenResty's luajit2 fork will happen (if at all, [perhaps this](https://github.com/openresty/luajit2/issues/80#issuecomment-574994881)).  I'd hope that we can reduce the number of luajit versions, e.g. to: original 2.0, original 2.1, "new" 2.1 and "new" 2.2 (with incompatible changes).
