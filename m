From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BOINC: WUProp tasks fail
Date: Wed, 07 Jun 2017 08:27:33 +0000
Message-ID: <26389.c306726621@nixpkgs.nixlore.dev>
In-Reply-To: <26389@nixpkgs.nixlore.dev>
References: <26389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26389#issuecomment-306726621
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably the WUProp project is compiled to run on "normal" distros and you'd need to patch the executable using patchelf, or compile it for nixos, before running it. I don't know if BOINC allows that sort of thing automatically or at all…
