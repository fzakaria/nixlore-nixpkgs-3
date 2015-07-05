From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installation: integrate trustedGRUB + fix broken equality check
Date: Sun, 05 Jul 2015 18:01:50 +0000
Message-ID: <8654.c118644381@nixpkgs.nixlore.dev>
In-Reply-To: <8654@nixpkgs.nixlore.dev>
References: <8654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8654#issuecomment-118644381
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington, could you maybe have a look at the changes in install-grub.pl, please? There seemed to be an error in the equality check system within install-grub.pl that should be fixed with this PR.
