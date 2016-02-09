From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative configuration of initrd networking
Date: Tue, 09 Feb 2016 20:21:54 +0000
Message-ID: <12800.c182045579@nixpkgs.nixlore.dev>
In-Reply-To: <12800@nixpkgs.nixlore.dev>
References: <12800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12800#issuecomment-182045579
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've taken that approach from Arch Linux; they use it instead of kernel IP autoconfiguration for the same tasks (NFS roots, for example) for some reason. Personally I think that configuration like this should be done in userspace and not in the kernel, but I don't have any strong preference.
