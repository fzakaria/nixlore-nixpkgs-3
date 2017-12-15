From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 21:44:22 +0000
Message-ID: <32651.c352119429@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352119429
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Hi, after add sha256 from nix-prefetch-git output in 2.x.nix, I got cmake error (from intree libs)
"url": "https://github.com/solvespace/solvespace",
  "rev": "b1d87bf284b32e875c8edba592113e691ea10bcd",
  "date": "2017-04-16T02:14:16+00:00",
  "sha256": "1n7rppzc7y23bv7qi3yp7y2f4bppp2fip9hvf0sqks7wbjwf4qws",
  "fetchSubmodules": true

After comment sha256 from 2.x.nix script all work around. I'm lost in thought.
