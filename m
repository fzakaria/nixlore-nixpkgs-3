From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Mon, 04 Nov 2019 11:28:41 +0000
Message-ID: <70949.c549313855@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-549313855
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the proposed solution, but journalbeat doesn't forward any log entry, maybe its because the actual journal entries are in `/var/log/journal/<an uuid>/` directory?
