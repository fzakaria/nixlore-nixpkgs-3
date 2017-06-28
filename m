From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Wed, 28 Jun 2017 22:26:32 +0000
Message-ID: <22277.c311809796@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-311809796
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think querying such information requires a database. One design is to let Nix become a database engine. Another (my idea) is to treat Nix as a data source and load that data into something which is already a database engine (don't really care which one) and then query that. Building the database index is an operation that should be done in the background. 

Can someone tell me why my idea would be a bad idea?
