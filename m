From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Wed, 04 Dec 2019 19:12:05 +0000
Message-ID: <74849.c561795447@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-561795447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the fix is actually working, I just had an own AmbientCapabilities definition in my configuration which didn't play nicely with the new options.
