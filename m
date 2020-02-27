From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Thu, 27 Feb 2020 15:35:29 +0000
Message-ID: <80727.c592026072@nixpkgs.nixlore.dev>
In-Reply-To: <80727@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#issuecomment-592026072
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on darwin :( seems like it's due to this upstream bug: http://sphinxsearch.com/bugs/view.php?id=2578

I imported a workaround for this particular issue from Homebrew:
https://github.com/Homebrew/homebrew-core/pull/8619/files#diff-df176d75fcc42a0ade34983e9ffc3193R47

I don't have a macOS to test on, unfortunately.

\\\\ edit

~~seems github is having some problems, my pushed fix didn't make it through yet :P~~
