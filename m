From: "Chocapikk" <Chocapikk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgread: init at 0-unstable-2026-01-18
Date: Sat, 26 Dec 2026 08:51:49 +0000
Message-ID: <486853.c8089072303@nixpkgs.nixlore.dev>
In-Reply-To: <486853@nixpkgs.nixlore.dev>
References: <486853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486853#issuecomment-8089072303
X-GitHub-Login: Chocapikk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fabaff, I am the author of pgread. Thanks for the package.

The source is tagged now, as you asked in Chocapikk/pgread#2. The first release is [v0.1.0](https://github.com/Chocapikk/pgread/releases/tag/v0.1.0), so the package can move from `0-unstable-2026-01-18` to a real version.

The version variable is unchanged (`github.com/Chocapikk/pgread/pgdump.Version`), so the `ldflags` of the derivation keep working. `go.mod` was tidied for this release, so the `vendorHash` changes.
