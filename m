From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Sat, 13 Apr 2019 10:12:39 +0000
Message-ID: <58905.c482796166@nixpkgs.nixlore.dev>
In-Reply-To: <58905@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#issuecomment-482796166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me and binaries appear to trivially "work" on non-nixos linux x86_64.

I _slightly_ wonder whether it would be "nicer" to reformat the names of the installed executables to something cleaner like `download-eggnog-data` rather than `download_eggnog_data.py`, but it's probably not important.
