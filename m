From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 10 Sep 2018 22:01:54 +0000
Message-ID: <38698.c420076092@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420076092
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I've now introduced the read-only and invisible `config.services.postgresql.postgresqlPackage` option in the last commit of https://github.com/NixOS/nixpkgs/compare/master...LumiGuide:pgsql-fixes-postgresqlPackage (https://github.com/NixOS/nixpkgs/commit/a1d18b73a3388f6a2f0275adb8bf337f1aa2336d). That commit also migrates all remaining modules to the new scheme. What do you say? Merge it here?
