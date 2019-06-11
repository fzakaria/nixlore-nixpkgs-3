From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.7.1 -> 0.7.2
Date: Tue, 11 Jun 2019 11:54:19 +0000
Message-ID: <62964.c500808228@nixpkgs.nixlore.dev>
In-Reply-To: <62964@nixpkgs.nixlore.dev>
References: <62964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62964#issuecomment-500808228
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto with buildLuarocksPackage plugin luadbi error worked- not loaded sql dirivers:
```
machine: output: sql error Error in SQL transaction: ...brg0sgx91k1d-lua5.2-luadbi-0.7.2-1/share/lua/5.2/DBI.lua:53: Cannot load driver MySQL. Available drivers are: (None)
example.com:storage_sql error Unable to read from database accounts store for cthon98: ...brg0sgx91k1d-lua5.2-luadbi-0.7.2-1/share/lua/5.2/DBI.lua:53: Cannot load driver MySQL. Available drivers are: (None)
```
Yes, modified test script. Writed to find error work prosody. I am using prosody with mysql.
