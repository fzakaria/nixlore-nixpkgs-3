From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: remove development components
Date: Wed, 23 Oct 2019 06:50:21 +0000
Message-ID: <70924.c545296159@nixpkgs.nixlore.dev>
In-Reply-To: <70924@nixpkgs.nixlore.dev>
References: <70924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70924#issuecomment-545296159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If tests work fine after applying patches, we can drop `doCheck`.
The staging patch should be reverted however.
