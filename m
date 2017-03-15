From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 24.0.0.221 -> 25.0.0.127 [Critical security fix]
Date: Wed, 15 Mar 2017 09:46:45 +0000
Message-ID: <23889.c286691550@nixpkgs.nixlore.dev>
In-Reply-To: <23889@nixpkgs.nixlore.dev>
References: <23889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23889#issuecomment-286691550
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this made it into 16.09 yet? I'm still seeing the below when rebuilding:

```
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for ‘/nix/store/xyc6appv10076qla0s25bp1zbbj1whsc-flash_player_npapi_linux.x86_64.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7k3q8ip9ckfc4v18kzm8258kla0hi0dc-flashplayer-24.0.0.221.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/j548rba5sr3m1r31j2qhb3b83892azw1-firefox-51.0.1.drv’: 1 dependencies couldn't be built
```
