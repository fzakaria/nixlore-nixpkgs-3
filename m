From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Sat, 18 Aug 2018 13:40:38 +0000
Message-ID: <45157.c414058692@nixpkgs.nixlore.dev>
In-Reply-To: <45157@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#issuecomment-414058692
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, verified `sqlplus` binary runs and connectivity via `sqlalchemy`/`cx_oracle` on both `x86_64-linux` and `x86_64-darwin`.
