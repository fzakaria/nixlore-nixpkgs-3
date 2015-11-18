From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Wed, 18 Nov 2015 13:28:03 +0000
Message-ID: <10726.c157712932@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-157712932
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ksplice is available for free but appears unmaintained. Other than that, perhaps [KernelCare](https://en.wikipedia.org/wiki/KernelCare), [kpatch](https://github.com/dynup/kpatch), or [kGraft](https://en.wikipedia.org/wiki/KGraft) could do the trick.
