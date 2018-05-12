From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sat, 12 May 2018 09:49:17 +0000
Message-ID: <40006.c388543751@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-388543751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40006&attempt_id=88c80840-33fc-4108-9b17-fe7c4c560152)

Attempted: nss

Partial log (click to expand)
```
cannot build derivation '/nix/store/95v4pg2hfrbskb3jf3krpgikfjv6cgnr-apple-framework-NetFS.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/31zqh6hrchxqd32md2k6akxs41asn9wf-apple-framework-OpenDirectory.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jnp3zyprgkmfb7iwdf6k2wa4syiqbg4g-apple-framework-CoreAudio.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8h5wr1lcz6vrbm5jg81yd6mza9q8bj8q-apple-framework-DiskArbitration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nnbz3wivjk6z1dm2dx5y8z61ijpm7v9b-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/35cn8lczfs8r7gsby7na1cilfa09yny2-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/phaw46bfmfxi5wxricsxcc8j5x92fm8c-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/shvk6mmk1n24q0rp45kiw2mhyyb4rysk-nspr-4.19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j4a71jn6fmzn41h8scjh5n78b43p8ww3-nss-3.36.1.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j4a71jn6fmzn41h8scjh5n78b43p8ww3-nss-3.36.1.drv' failed
```
