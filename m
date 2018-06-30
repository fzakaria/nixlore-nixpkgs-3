From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.16 -> 0.9.35
Date: Sat, 30 Jun 2018 12:33:17 +0000
Message-ID: <42813.c401538381@nixpkgs.nixlore.dev>
In-Reply-To: <42813@nixpkgs.nixlore.dev>
References: <42813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42813#issuecomment-401538381
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized I had sandboxing commented out in my config.
That problem here was that I needed to make the post install script executable.
It builds now.
