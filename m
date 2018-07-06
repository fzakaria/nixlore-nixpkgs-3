From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: 1.8.10 -> 1.8.14
Date: Fri, 06 Jul 2018 16:49:43 +0000
Message-ID: <43123.c403088540@nixpkgs.nixlore.dev>
In-Reply-To: <43123@nixpkgs.nixlore.dev>
References: <43123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43123#issuecomment-403088540
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and the change to the `appindicator` flag is in response to build failing otherwise, complaining valid options were... well, here's what it printed:
```
  meson.build:234:2: ERROR:  Problem encountered: Options allowed for -Dappindicator=<str> are: no, yes|auto, ayatana, ubuntu.
```
