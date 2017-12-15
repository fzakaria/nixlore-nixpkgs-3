From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra: 3.0.9 -> 3.11.1
Date: Fri, 15 Dec 2017 08:48:15 +0000
Message-ID: <32702.c351948106@nixpkgs.nixlore.dev>
In-Reply-To: <32702@nixpkgs.nixlore.dev>
References: <32702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32702#issuecomment-351948106
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cassandra 3.0 continues to be supported until after the next major version (which is not planned), so I suggest we keep supporting it too. People often like a very stable database and the 3.0 series seems to be precisely that. I suggest keeping it and pointing the cassandra attribute at 3.15.
