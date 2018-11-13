From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.16 -> 3.3.19
Date: Tue, 13 Nov 2018 21:12:10 +0000
Message-ID: <50202.c438438197@nixpkgs.nixlore.dev>
In-Reply-To: <50202@nixpkgs.nixlore.dev>
References: <50202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50202#issuecomment-438438197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

De-vendoring would require some heavier patching: https://github.com/arangodb/arangodb/blob/devel/3rdParty/CMakeLists.txt
