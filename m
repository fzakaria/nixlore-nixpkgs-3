From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Thu, 18 Apr 2019 23:33:48 +0000
Message-ID: <57979.c484722889@nixpkgs.nixlore.dev>
In-Reply-To: <57979@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#issuecomment-484722889
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 
> I guess we could test on master and see how many people would complain about it.

I can't upgrade to latest unstable because of this. I get no useful error messages:

```
builder for '/nix/store/d2hphy6y9hn4wsj513b70vw8w3hnbzvp-nginx.conf.drv' failed with exit code 1; last 10 log lines:
   }
  }
  
  ==================== Summary ===================
  Total issues:
      Unspecified: 0
      Low: 0
      Medium: 1
      High: 1
cannot build derivation '/nix/store/7r84gqm501i30qqfhzvdvlv1bzg6fsr7-unit-nginx.service.drv': 1 dependencies couldn't be built
```
