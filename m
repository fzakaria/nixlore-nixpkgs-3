From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update pkgs
Date: Wed, 04 Jan 2017 08:40:19 +0000
Message-ID: <21615.c270320505@nixpkgs.nixlore.dev>
In-Reply-To: <21615@nixpkgs.nixlore.dev>
References: <21615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21615#issuecomment-270320505
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I started a `nix-build` job for all updated packages on a VM in the cloud of my university, though it

```
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/2r2hb5kqqzrpir44fws2v2zy9j5b7ai5.narinfo’ (Curl error 6) 
```

all the time. I would at least wait until this job finished, though that might some time as it seems that internet connection on the VM is _really_ bad right now.
