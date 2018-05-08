From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Tue, 08 May 2018 15:35:16 +0000
Message-ID: <39616.c387445035@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-387445035
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I tried, and is the correct upgrade path. But right now it's not possible because webkitgtk-2.4.11, a dependency of gnucash 2.6, doesn't build due to missing `xdamage`.
