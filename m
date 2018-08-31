From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folium: 0.5.0 -> 0.6.0
Date: Fri, 31 Aug 2018 09:23:54 +0000
Message-ID: <45851.c417607203@nixpkgs.nixlore.dev>
In-Reply-To: <45851@nixpkgs.nixlore.dev>
References: <45851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45851#issuecomment-417607203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45851&attempt_id=63cecf40-921a-4ded-b008-52d06ba26d99)

Attempted: pythonPackages.folium

Partial log (click to expand)
```
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/1cqf65cw2pi2s00swl95dynaqm319hwk-python2.7-urllib3-1.23/lib/python2.7/site-packages (from requests->folium==0.6.0) (1.23)
Requirement already satisfied: chardet<3.1.0,>=3.0.2 in /nix/store/kp7wp687689ix61hn94f429xak2aasq9-python2.7-chardet-3.0.4/lib/python2.7/site-packages (from requests->folium==0.6.0) (3.0.4)
Installing collected packages: folium
Successfully installed folium-0.6.0
/private/tmp/nix-build-python2.7-folium-0.6.0.drv-0/folium-0.6.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vjraafg1jqxnbsafp3nm6nxvyi4ml4x-python2.7-folium-0.6.0/lib
patching script interpreter paths in /nix/store/9vjraafg1jqxnbsafp3nm6nxvyi4ml4x-python2.7-folium-0.6.0
/nix/store/9vjraafg1jqxnbsafp3nm6nxvyi4ml4x-python2.7-folium-0.6.0
```
