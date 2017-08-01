From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Tue, 01 Aug 2017 16:40:56 +0000
Message-ID: <27790.c319427050@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319427050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant the following doesn't work:
```
$(nix-build -A masterpdfeditor)/bin/masterpdfeditor4
```
whereas
```
$ nix-env -iA masterpdfeditor -f . && masterpdfeditor4

```
should.

Note that running it from the store did work for me, but I suppose that's because I have a Plasma desktop with the same version of Qt.
