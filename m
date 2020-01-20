From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Mon, 20 Jan 2020 05:56:50 +0000
Message-ID: <73406.c576118812@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-576118812
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, I use `fetchgitPrivate` as much as possible. Because:
- building on remote server with fast connection,
- suffers low-speed Wi-Fi,
- `fetchGit` is slow since cloning and uploading some big and frequently changing repositories takes extra time.

I wish we could have fetch and build remotely with local ssh keys...
