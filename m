From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Haskell package set to LTS 15.9 (plus other fixes)
Date: Sun, 26 Apr 2020 01:25:34 +0000
Message-ID: <85926.c619464170@nixpkgs.nixlore.dev>
In-Reply-To: <85926@nixpkgs.nixlore.dev>
References: <85926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85926#issuecomment-619464170
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did quite well; I can _almost_ advance my static-haskell-nix pin:

https://buildkite.com/nh2/static-haskell-nix/builds/377#a78197af-38a9-4ccc-af3b-5902055f2075

Remaining as failing seem to be mainly

```
pantry-0.2.0.0
stack-2.1.3.1
```

as we didn't manage to fully do that yesterday.
