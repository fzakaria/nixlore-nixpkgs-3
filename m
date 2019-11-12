From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 12 Nov 2019 22:43:56 +0000
Message-ID: <71860.c553151627@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553151627
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just checked:
```
$ cat result-dev/lib/pkgconfig/libmariadb.pc
...
Libs.private: -lz -ldl -lm -lpthread -lssl -lcrypto
```

This doesn't make any sense, sorry...
