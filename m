From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Fri, 07 Jul 2017 22:56:34 +0000
Message-ID: <18223.c313811642@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-313811642
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but after fixing the go_1_6 build at all on macOS Sierra (#27230), the test `crypto/x509` passes fine for me, so it seems this can be closed?

(The minimal example linked by @zimbatm above also works fine (as is, builds, and the executable executes happily), also after changing it to use `buildGo16Package`.)
