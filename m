From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 2.0.0 -> 2.0.1
Date: Fri, 30 Nov 2018 08:27:23 +0000
Message-ID: <51269.c443128534@nixpkgs.nixlore.dev>
In-Reply-To: <51269@nixpkgs.nixlore.dev>
References: <51269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51269#issuecomment-443128534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51269&attempt_id=8ef104bc-b9c0-4a60-bc91-63c18937f578)

Attempted: pgcli

Partial log (click to expand)
```
Requirement already satisfied: sqlparse<0.3.0,>=0.2.2 in /nix/store/ii7f3lwzgj8ywx28s21kczbamfwryi6s-python2.7-sqlparse-0.2.2/lib/python2.7/site-packages (from pgcli==2.0.1) (0.2.2)
Requirement already satisfied: psycopg2<2.8,>=2.7.4 in /nix/store/v2979p76imkk5ms1x5krnrz4r4g7xy4x-python2.7-psycopg2-2.7.5/lib/python2.7/site-packages (from pgcli==2.0.1) (2.7.5)
Requirement already satisfied: click>=4.1 in /nix/store/drshq8f2q8qh0x372fi2g40h6jcfg6kz-python2.7-click-6.7/lib/python2.7/site-packages (from pgcli==2.0.1) (6.7)
Requirement already satisfied: cli-helpers[styles]>=1.0.1 in /nix/store/aablxxrfsq0n2b0lcy8m6zf5nzhpfbi1-python2.7-cli_helpers-1.0.2/lib/python2.7/site-packages (from pgcli==2.0.1) (1.0.2)
Requirement already satisfied: pgspecial>=1.11.2 in /nix/store/8l329szrwf7ada82r7ay1gmimv5nx57i-python2.7-pgspecial-1.11.2/lib/python2.7/site-packages (from pgcli==2.0.1) (1.11.2)
Collecting prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
  Could not find a version that satisfies the requirement prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1) (from versions: )
No matching distribution found for prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
builder for '/nix/store/8sgah66qx83w25dn5l2vk7i8wsbmdxs1-pgcli-2.0.1.drv' failed with exit code 1
error: build of '/nix/store/8sgah66qx83w25dn5l2vk7i8wsbmdxs1-pgcli-2.0.1.drv' failed
```
