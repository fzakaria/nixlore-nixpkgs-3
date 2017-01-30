From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport Linux 4.9 to release-16.09
Date: Mon, 30 Jan 2017 17:19:16 +0000
Message-ID: <22274.c276125697@nixpkgs.nixlore.dev>
In-Reply-To: <22274@nixpkgs.nixlore.dev>
References: <22274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22274#issuecomment-276125697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that commit didn't introduce `importJSON`; the expression was/is using it on 16.09 already.
