From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium fails on CentOS
Date: Wed, 04 Nov 2015 13:16:28 +0000
Message-ID: <10809.c153716861@nixpkgs.nixlore.dev>
In-Reply-To: <10809@nixpkgs.nixlore.dev>
References: <10809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10809#issuecomment-153716861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium needs either suid or a recent enough kernel. In nix store we don't allow suid. I suspect the CentOS kernel is too old. See #895 for details. I consider this a duplicate &ndash; better discuss on the original issue.
