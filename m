From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Mon, 29 Apr 2019 23:47:28 +0000
Message-ID: <56621.c487781698@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-487781698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ rg /usr/share result
result/share/ibus-table/engine/ibus_table_location.py
55:        IBUS_TABLE_LOCATION['data'] = "/usr/share/ibus-table/"

result/share/ibus-table/engine/factory.py
71:                        db_dir = "/usr/share/ibus-table/tables"
```
