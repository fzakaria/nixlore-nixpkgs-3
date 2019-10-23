From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim update.py: allow different in and out files
Date: Wed, 23 Oct 2019 12:34:55 +0000
Message-ID: <71798.c545421860@nixpkgs.nixlore.dev>
In-Reply-To: <71798@nixpkgs.nixlore.dev>
References: <71798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71798#issuecomment-545421860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please re-format the file with black as well:

```
$ nix run nixpkgs.python3Packages.black -c black update.py
```
