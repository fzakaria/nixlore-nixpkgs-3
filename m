From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Mon, 13 Mar 2017 03:13:08 +0000
Message-ID: <23769.c286006098@nixpkgs.nixlore.dev>
In-Reply-To: <23769@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#issuecomment-286006098
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a reasonable solution, though I may be wrong.

Would it make sense to remove the LD_LIBRARY_PATH munging and do the same rpath magic for librenderdoc? It's a minor quibble, as either works, but consistency is nice.
