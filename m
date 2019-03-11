From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.0.1 -> 1.1.0
Date: Mon, 11 Mar 2019 20:41:12 +0000
Message-ID: <57364.c471720878@nixpkgs.nixlore.dev>
In-Reply-To: <57364@nixpkgs.nixlore.dev>
References: <57364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57364#issuecomment-471720878
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
hash mismatch in fixed-output derivation '/nix/store/ir6mad47zs8kh3h1r3vdfkiq7b6w75d6-geoip2-golang':
  wanted: sha256:0v698bzs8lb59cqpsa9cf4sl8rdsvnnmaravhbfn6g6i511ppclr
  got:    sha256:10pvjmbm1wc8xxwqlcfhdj2mciiyfddghmp6jyn7brd4mg65ppy2
```

and:

```
hash mismatch in fixed-output derivation '/nix/store/1rds9w66wr2rg23rf7kpl5y17rbybfh8-maxminddb-golang-26fe5ac':
  wanted: sha256:1i6d935f3cv9djpjvc2ibh8aps8jqvg454b9pkwg2h98al759ggk
  got:    sha256:0szb96zq1jbd9zpf4qn9zng4582ww9mg8zgrqxbkkpf3862r6n49
```

After manually fixing those two hashes it builds.
