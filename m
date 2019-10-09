From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: fix socket path
Date: Wed, 09 Oct 2019 11:50:05 +0000
Message-ID: <70010.c539966222@nixpkgs.nixlore.dev>
In-Reply-To: <70010@nixpkgs.nixlore.dev>
References: <70010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70010#issuecomment-539966222
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find a changelog entry, but [this commit](https://github.com/MariaDB/mariadb-connector-c/commit/28edd6d18edbc51498f2320f18280feb1103b087) seems to be responsible. It's from 2016, but it seems like nixpkgs only has 3.x since [August of this year](https://github.com/NixOS/nixpkgs/commit/3def2b4b6a550ca02c36f2f2eefc899921dc5e9b).
