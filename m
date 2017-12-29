From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 29 Dec 2017 05:19:53 +0000
Message-ID: <31094.c354399409@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-354399409
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing this on the current master (for testing), `ibus-engines.m17n` does not build with:
```
checking for
    ibus-1.0 >= 1.4
... no
configure: error: Package requirements (
    ibus-1.0 >= 1.4
) were not met:

Package 'gobject-2.0', required by 'ibus-1.0', not found
```
