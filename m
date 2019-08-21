From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 21 Aug 2019 23:52:19 +0000
Message-ID: <67187.c523692151@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-523692151
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need help to figure out how to build the tiledb documentation. https://github.com/Intel-HLS/TileDB/wiki/Building-TileDB#step-8---build-tiledb and also how to run its gtest for the checkPhase. Anybody know how to do this?

for the docs:
```
preInstall = ''
  make doc
'';
```
for the gtest, no idea
