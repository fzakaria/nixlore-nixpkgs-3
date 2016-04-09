From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install unstable 16.03pre69762 fails
Date: Sat, 09 Apr 2016 18:09:57 +0000
Message-ID: <10230.c207823704@nixpkgs.nixlore.dev>
In-Reply-To: <10230@nixpkgs.nixlore.dev>
References: <10230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10230#issuecomment-207823704
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a lot of trouble trying to get any more details out of nixos-install trace log and gave up.

To reproduce:
Deploy a fresh ubuntu/debian vm and run basically theses steps, but instead of loopback mounting an ext4 image, just bindmount (or no mount) the target directory:
https://gist.github.com/elitak/996e3b3c54c07409c8f2
