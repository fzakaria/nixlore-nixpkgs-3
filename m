From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kafka java.net.UnknownHostException:
Date: Thu, 09 Aug 2018 02:36:01 +0000
Message-ID: <44798.c411617716@nixpkgs.nixlore.dev>
In-Reply-To: <44798@nixpkgs.nixlore.dev>
References: <44798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44798#issuecomment-411617716
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i add configuration and rebuild nixos, it's okay now.
```nix
  networking.hostName = "larluo-nixos"; # Define your hostname.
  networking.extraHosts = 
    ''
      127.0.0.1 larluo-nixos
    '' ;
```
