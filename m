From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Thu, 18 Apr 2019 17:45:58 +0000
Message-ID: <48311.c484610273@nixpkgs.nixlore.dev>
In-Reply-To: <48311@nixpkgs.nixlore.dev>
References: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311#issuecomment-484610273
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this too.

```
{
  "url": "https://github.com/NixOS/nixpkgs-channels",
  "rev": "fab6d810b5ac32f6d20fa2a77b97e8fbe0ffbd90",
  "date": "2019-04-18T10:14:50+02:00",
  "sha256": "1k5sgd3s6b1ka7fpssc0h8xv6jmgx7lfc8myczhsa1vkmga2kwvh",
  "fetchSubmodules": false
}
```

Could it be coming from https://github.com/NixOS/nixpkgs-channels/commit/f9505a1e1cc04788107bf320e980d9589bd41a83 ?
