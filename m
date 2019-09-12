From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Thu, 12 Sep 2019 11:06:34 +0000
Message-ID: <68353.c530776611@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-530776611
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Using `types.either` to ensure backwards compatibility was my first approach for the postgresql work I did. Unfortunately, it doesn't work very well with the documentation generation - the submodule options will be missing in the manual.
