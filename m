From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node: fix builds similar to sqlite3 where modules are bundled
Date: Sun, 09 Nov 2014 15:13:45 +0000
Message-ID: <4850.c62306453@nixpkgs.nixlore.dev>
In-Reply-To: <4850@nixpkgs.nixlore.dev>
References: <4850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4850#issuecomment-62306453
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the performance impact, we have 200+ dependencies in project using npm2nix, so scanning all files takes some time i guess?
