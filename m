From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Wed, 18 Nov 2015 22:24:59 +0000
Message-ID: <10514.c157884275@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-157884275
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aborsu also.. it would be awesome if someone could set owncloudPackage from the configuration.. example:

```
          extraSubservices = [
            {
              trustedDomain = "aborsu.local";
              owncloudPackage = pkgs.owncloud705;
              serviceType = "owncloud";
              dbUser = "owncloud";
              dbPassword = "SECRET";
              adminUser = "aborsu";
              adminPassword = "SECRET";
            }
          ];
```

this makes sense as multiple ownclouds are packaged
