From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NAR_info_file_'xxx'_is_signed_by_unknown_key_=E2=80=98hydra?= =?utf-8?q?.nixos.org-1=E2=80=99;_ignoring?=
Date: Wed, 05 Aug 2015 19:50:01 +0000
Message-ID: <9129.c128128214@nixpkgs.nixlore.dev>
In-Reply-To: <9129@nixpkgs.nixlore.dev>
References: <9129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9129#issuecomment-128128214
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because signing is enforced in master now and we don't have a
trusted key added for hydra by default.

On Wed, Aug 5, 2015, 12:29 Ivan Sorokin notifications@github.com wrote:

> Yes. I booted a previous system (based on revision 09db60c
> https://github.com/NixOS/nixpkgs/commit/09db60c5ef3895c5f42f208f17856ca5902f5bde)
> and nixos-rebuild work correctly here.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9129#issuecomment-128120763.
