From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_tzinfo_to_sql errors with tzdata 2013f and above
Date: Mon, 26 Jan 2015 08:40:19 +0000
Message-ID: <5981.c71428521@nixpkgs.nixlore.dev>
In-Reply-To: <5981@nixpkgs.nixlore.dev>
References: <5981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5981#issuecomment-71428521
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pashev@nixos:~/nixpkgs]$ /nix/store/l9wcg5md0c01jhfmk943ygf9b67gxli0-mysql-5.1.73/bin/mysql_tzinfo_to_sql /nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo/ >/dev/null
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//iso3166.tab' as time zone. Skipping it.
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//posix/iso3166.tab' as time zone. Skipping it.
Warning: Skipping directory '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//posix/posix': to avoid infinite symlink recursion.
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//posix/zone.tab' as time zone. Skipping it.
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//posix/zone1970.tab' as time zone. Skipping it.
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//zone.tab' as time zone. Skipping it.
Warning: Unable to load '/nix/store/m4fgmmsnl8wkmxzvas3kv71sa13v6mj4-tzdata-2014j/share/zoneinfo//zone1970.tab' as time zone. Skipping it.
```
