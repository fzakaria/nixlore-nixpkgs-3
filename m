From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Sun, 22 Oct 2017 17:04:37 +0000
Message-ID: <30682.c338492770@nixpkgs.nixlore.dev>
In-Reply-To: <30682@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682#issuecomment-338492770
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- If I am correct `zlib` support is currently enabled.
- `szip` is listed as unfree. Does alembic need `szip` support to function? If not, then it should not use `szip` by default.
