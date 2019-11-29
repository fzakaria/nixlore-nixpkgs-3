From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Fri, 29 Nov 2019 01:30:10 +0000
Message-ID: <70949.c559630897@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-559630897
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed my issue, it was a configuration problem where a configuration with deprecated options passed the `journalbeat test config`  but really I had to update it by dropping anything obsolete. In the end, no additional log path specification was necessary.
