From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.1.2 -> 3.1.4
Date: Fri, 12 May 2017 20:13:04 +0000
Message-ID: <25747.c301174771@nixpkgs.nixlore.dev>
In-Reply-To: <25747@nixpkgs.nixlore.dev>
References: <25747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25747#issuecomment-301174771
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some errors related and possibly related to #25746 (not so sure about the pid warnings)

$ ./result/bin/neo4j start
/nix/store/b0h3j5rsmfydmkq194frvnfd8x4gyv7z-neo4j-3.1.4/share/neo4j/bin/neo4j: line 36: compgen: command not found
Starting Neo4j.
WARNING: Max 1024 open files allowed, minimum of 40000 recommended. See the Neo4j manual.
/nix/store/b0h3j5rsmfydmkq194frvnfd8x4gyv7z-neo4j-3.1.4/share/neo4j/bin/neo4j: line 201: /nix/store/b0h3j5rsmfydmkq194frvnfd8x4gyv7z-neo4j-3.1.4/share/neo4j/run/neo4j.pid: Permission denied
/nix/store/b0h3j5rsmfydmkq194frvnfd8x4gyv7z-neo4j-3.1.4/share/neo4j/bin/neo4j: line 200: /nix/store/b0h3j5rsmfydmkq194frvnfd8x4gyv7z-neo4j-3.1.4/share/neo4j/logs/neo4j.log: Permission denied
