From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Fri, 18 Oct 2019 21:01:05 +0000
Message-ID: <68353.r304135368@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#pullrequestreview-304135368
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a rule I'm against options which add "best effort", imperative options to Nix. Deleting a  user from these settings doesn't delete the user from the system, and I think that is something we want to avoid in NixOS.

A good hint that the option either doesn't belong or doesn't function properly is having the word `ensure` in the name.
