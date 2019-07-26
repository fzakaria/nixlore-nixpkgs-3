From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unzip: CVE-2019-13232"
Date: Fri, 26 Jul 2019 03:50:55 +0000
Message-ID: <65393.c515298507@nixpkgs.nixlore.dev>
In-Reply-To: <65393@nixpkgs.nixlore.dev>
References: <65393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65393#issuecomment-515298507
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just scanned through comments and since it seems this hasn't been mentioned:

The CVE patch we're using explicitly mentions it requires another patch in order to work correctly.

Without this patch I'm observing incorrect flagging of zip's as "zip bombs", with the mentioned prereq it works properly.  So I vote we go in that direction?
