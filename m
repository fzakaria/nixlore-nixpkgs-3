From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MariaDB/MySQL `mysqldumpslow` command needs shebang fixes
Date: Thu, 21 Jul 2022 13:02:53 +0000
Message-ID: <57030.c1191458870@nixpkgs.nixlore.dev>
In-Reply-To: <57030@nixpkgs.nixlore.dev>
References: <57030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57030#issuecomment-1191458870
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
head -1 /run/current-system/sw/bin/mysqldumpslow
#!/nix/store/shcf3zkfj539v17hjs4s1rnh2pq8b1rn-perl-5.34.1-env/bin/perl
```
LGTM. Which package are you getting this from? For me it's `mariadb-server-10.6.8`.
