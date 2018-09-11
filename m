From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 11 Sep 2018 14:58:51 +0000
Message-ID: <38698.c420304772@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420304772
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for the excellent explanation and RFC. Then I think I will be merging this into `staging` soon.

@vcunat as 18.09 release manager, is there a chance that [this can still be cherry-picked](https://github.com/NixOS/nixpkgs/compare/release-18.09...LumiGuide:pgsql-fixes-release-18.09) in `release-18.09` once this is merged in `master`? Or is that out of the question?

@GrahamcOfBorg test postgresql.postgresql10  postgresql.postgresql11  postgresql.postgresql93  postgresql.postgresql94  postgresql.postgresql95  postgresql.postgresql96
