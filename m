From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: switch to python38 for 20.09
Date: Mon, 06 Jan 2020 08:59:58 +0000
Message-ID: <71220.c571058830@nixpkgs.nixlore.dev>
In-Reply-To: <71220@nixpkgs.nixlore.dev>
References: <71220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71220#issuecomment-571058830
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `python37Packages` and `python38Packages` there wasn't much of a difference. Given the upcoming 20.03 release I do not want to wait another month with making such change or it would get too close to branch-off. Now we can see how many applications are compatible, and if its too few, we can always revert before branch-off.
