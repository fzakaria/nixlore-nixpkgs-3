From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Sat, 10 Feb 2018 03:58:01 +0000
Message-ID: <34726.c364623869@nixpkgs.nixlore.dev>
In-Reply-To: <34726@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#issuecomment-364623869
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Started implementing:
https://github.com/NixOS/nixpkgs/pull/34726/files#diff-ea6923168f021d53db143439baafd2e1R68
https://github.com/NixOS/nixpkgs/pull/34726/files#diff-caf7da1731d1ad19541463201ca275caR14

Applied a patch not to run `setcap` at build time and instead use `security.wrappers` on NixOS.

Not sure what to do about the absolute paths in https://github.com/adisbladis/nixpkgs/blob/b323fe38530fa0bc69ab0070743d5c8bb235c0b2/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch though.
Any ideas?
