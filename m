From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] brave: 1.3.118 -> 1.4.95
Date: Tue, 03 Mar 2020 18:26:31 +0000
Message-ID: <81078.c594097384@nixpkgs.nixlore.dev>
In-Reply-To: <81078@nixpkgs.nixlore.dev>
References: <81078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81078#issuecomment-594097384
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffLabonte  See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.

Comment from IRC was:
> the commit header in the backport PR is different from the commit on master
> (the backport PR) nixos: Update brave from 1.3.118 to 1.4.95 (on master) brave: 1.3.118 -> 1.4.95
> the latter commit message is correct per the contribution guidelines (pkgname: old_verison -> new_version)

The above can be done by just doing `git cherry-pick -x` (e also if you want to edit the message with a reason).
