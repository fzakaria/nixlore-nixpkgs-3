From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Wed, 22 Jun 2016 12:22:58 +0000
Message-ID: <16356.c227726594@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227726594
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl thanks, it works fine now. I have the impression `systemctl --user enable emacs` is not necessary (and not supported by NixOS). Can I change the comment at https://github.com/NixOS/nixpkgs/pull/16356/commits/99f4e40b83d09eaad07c1979d657916ff2585fb9#diff-754738b9bf80ce26b4b69e5e7216cb28R32 ?

Can I merge the PR?
