From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gitlab version bump
Date: Mon, 14 Mar 2016 12:28:59 +0000
Message-ID: <13906.c196290158@nixpkgs.nixlore.dev>
In-Reply-To: <13906@nixpkgs.nixlore.dev>
References: <13906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13906#issuecomment-196290158
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah you found the mail sending bug :heart:
Already tried finding that but didn't see the typo :hear_no_evil: 

Generally we use the upstream Gemfile.lock and generate a new gemset.nix (adding the nulladapter) from there but should be find for this minor bump.
