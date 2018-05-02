From: "andrewmiller1" <andrewmiller1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j cannot write to disk
Date: Wed, 02 May 2018 01:45:22 +0000
Message-ID: <39690.c385840912@nixpkgs.nixlore.dev>
In-Reply-To: <39690@nixpkgs.nixlore.dev>
References: <39690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39690#issuecomment-385840912
X-GitHub-Login: andrewmiller1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was running all along. Use `systemctl` to control `neo4j.service`. Use `cypher-shell`. Initial login is `neo4j` user and `neo4j` password.

If the `neo4j` command is supposed to work, then this issue can be reopened.
