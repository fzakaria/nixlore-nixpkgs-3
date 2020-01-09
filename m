From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] Mark various versions of firefox and derivatives as vulnerable
Date: Thu, 09 Jan 2020 22:15:50 +0000
Message-ID: <77398.c572781742@nixpkgs.nixlore.dev>
In-Reply-To: <77398@nixpkgs.nixlore.dev>
References: <77398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77398#issuecomment-572781742
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the iso's and vms use firefox so they won't evaluate with this. And haven't we already declared 19.03 as EOL (and subsequently possibly having security vulnerabilities).
We'd in no way have the resources to mark every package with vulnerabilities on EOL releases.
Additionally, every person who uses firefox on 19.09 (not that I'm trying to support them) is going to have an issue building their configuration and would have to make a change. I don't think that's an appropriate change to make in any stable distribution.
