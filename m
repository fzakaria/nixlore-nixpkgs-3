From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Wed, 23 Oct 2019 06:50:29 +0000
Message-ID: <68353.c545296207@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-545296207
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a rule I'm against options which add "best effort", imperative options to Nix. Deleting a user from these settings doesn't delete the user from the system, and I think that is something we want to avoid in NixOS.
> 
> A good hint that the option either doesn't belong or doesn't function properly is having the word `ensure` in the name.

Since I'm new to NixOs, couldnt we just modify the ensure script to delete users?
