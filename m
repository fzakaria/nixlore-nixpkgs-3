From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.2.1 -> 13.5.0
Date: Mon, 11 Nov 2019 21:53:59 +0000
Message-ID: <73255.c552633745@nixpkgs.nixlore.dev>
In-Reply-To: <73255@nixpkgs.nixlore.dev>
References: <73255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73255#issuecomment-552633745
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/kld93k891myscac7dwhbzmk7shvp5dgl-mediathekview-13.2.1	  465469184
/nix/store/wx089v8nbw8jw4qpz2j9qx1ncbl33aql-mediathekview-13.5.0	 1171387872
````

I guess that is due to the switch to OpenJDK, the derivation itself is only 64M, OpenJDK is about 1.1 GB.
