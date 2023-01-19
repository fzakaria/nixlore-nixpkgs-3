From: "klarkc" <klarkc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Thu, 19 Jan 2023 18:19:08 +0000
Message-ID: <38635.c1397415901@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1397415901
X-GitHub-Login: klarkc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry @nartamonov, I've been using Nix since for a while now and haven't had any major issues except for some rare out of memory events when building on my modest laptop. However, there are new features currently being developed that aim to improve performance, such as [file deduplication](https://github.com/NixOS/nixpkgs/issues/89380), [ca-derivations](https://nixos.wiki/wiki/Ca-derivations), and [RFCs](https://github.com/NixOS/rfcs).
