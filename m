From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Tue, 20 Nov 2018 06:44:27 +0000
Message-ID: <50665.c440162405@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-440162405
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of the vendor-site-scraping updaters inside Nixpkgs contain more code for version retrieval than for actual updates; so maybe they could just lose their expression-editing logic so the build-checks and GitHub-communication could be unified.

I wonder if adding an obligatory «backend» and optional «changelog» entry is a cheap change which could be used as an excuse to announce that backends are welcome.
