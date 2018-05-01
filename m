From: "andrewmiller1" <andrewmiller1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j cannot write to disk
Date: Tue, 01 May 2018 12:55:52 +0000
Message-ID: <39690.c385664463@nixpkgs.nixlore.dev>
In-Reply-To: <39690@nixpkgs.nixlore.dev>
References: <39690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39690#issuecomment-385664463
X-GitHub-Login: andrewmiller1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I'm working on getting it working live.

Though the test connected. I'm wonder if it already had connected just fine though. The issue was probably the logging on the read only share drive.

One thing though.. and if this question is outside the scope of what you feel like answering, it's appropriate to not work on an answer. I'm trying to learn GNU and everything. Since Neo4j community is GPLv3, and Neo4j enterprise is AGPLv3, isn't Neo4j fully free for our purposes? They have commercial licenses if you want to use it inside a product your selling, but that doesn't restrict anybody. Only opens new doors. How do people make money to eat if additionally providing the option of a commercial license is tainting your software?
