From: "calvinchengx" <calvinchengx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Tue, 07 Jul 2015 08:22:07 +0000
Message-ID: <8451.c119115740@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-119115740
X-GitHub-Login: calvinchengx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, git cherry picking these 3 commits:
- https://github.com/NixOS/nixpkgs/commit/f667310c066ca7f773518b2efb94e76ebea08163#diff-261a832c52b50d6eb56993b96a8f228e
- https://github.com/NixOS/nixpkgs/commit/c66be6378d8bbcea271b2d2102741fdda87ec8fe 
- https://github.com/NixOS/nixpkgs/commit/b21fd5d066baadb06ca8e9a2accfcb4e94c60a09#diff-261a832c52b50d6eb56993b96a8f228e

solved my problem on nixos-unstable. Thanks for letting me know it's fixed in master.
