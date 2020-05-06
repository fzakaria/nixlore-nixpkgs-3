From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beforePlugins` removed from vim-utils causes issues for some vim plugins
Date: Wed, 06 May 2020 01:22:04 +0000
Message-ID: <86849.c624395797@nixpkgs.nixlore.dev>
In-Reply-To: <86849@nixpkgs.nixlore.dev>
References: <86849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86849#issuecomment-624395797
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The beforePlugins was added in https://github.com/NixOS/nixpkgs/pull/66536 as an attempt to fix an issue with the terraform plugin, but it was removed in https://github.com/NixOS/nixpkgs/pull/77143 because I found another/better way to fix it. I don't mind bringing it back if it's useful to you. Please file a PR, and we can discuss it.
