From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 2.1.3 -> 2.3.3 & neo4j service: adjustment to version 2.3.3
Date: Thu, 07 Apr 2016 09:55:52 +0000
Message-ID: <14505.c206791569@nixpkgs.nixlore.dev>
In-Reply-To: <14505@nixpkgs.nixlore.dev>
References: <14505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14505#issuecomment-206791569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug. I have to fix it. The "data/log" dir should be created, not just a "log" dir. Please do not merge it until then.
