From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS on EFI based Intel NUC using USB stick does not output to VGA console
Date: Wed, 31 Oct 2018 13:45:26 +0000
Message-ID: <49511.c434692412@nixpkgs.nixlore.dev>
In-Reply-To: <49511@nixpkgs.nixlore.dev>
References: <49511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49511#issuecomment-434692412
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now deactivated UEFI boot on the NUC and installation works fine.

Why is ubuntu able to install with UEFI without problems but NixOS seems to have issues with that?
