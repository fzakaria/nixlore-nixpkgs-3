From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Sat, 11 Jan 2020 16:53:14 +0000
Message-ID: <73165.c573333497@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-573333497
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheSirC You probably want to chown /home/sirc/.factorio/ to your user and group, and make sure all the files have the correct writ-ability.
