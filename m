From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 22:59:15 +0000
Message-ID: <42748.c401962411@nixpkgs.nixlore.dev>
In-Reply-To: <42748@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#issuecomment-401962411
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All requested changes made with the exception of the 'semantic config thing', which I think is a good idea, though I haven't the time to rework it just yet. It should require much less upkeep of the module as changes / deprecations are made to Neo4j config settings over time.
