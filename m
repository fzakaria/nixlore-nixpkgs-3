From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: add macOS bundle
Date: Tue, 29 Dec 2026 02:26:04 +0000
Message-ID: <582005.c8171692304@nixpkgs.nixlore.dev>
In-Reply-To: <582005@nixpkgs.nixlore.dev>
References: <582005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582005#issuecomment-8171692304
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`VectorCraft -> ../../../../bin/vectorcraft`

Shouldn't this use `makeBinaryWrapper` instead of a symlink?

Although the application does open without issues.
