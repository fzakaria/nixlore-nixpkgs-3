From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Sun, 18 Nov 2018 01:18:40 +0000
Message-ID: <50323.c439659995@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439659995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also set `checkTarget` to `test` in cmake setup hook, but `ctest` looks cleaner to me and is analogous to what meson does.
