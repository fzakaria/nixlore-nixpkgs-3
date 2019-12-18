From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: Fix hie-bios test suite
Date: Wed, 18 Dec 2019 13:15:05 +0000
Message-ID: <75869.c567026338@nixpkgs.nixlore.dev>
In-Reply-To: <75869@nixpkgs.nixlore.dev>
References: <75869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75869#issuecomment-567026338
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typical build errors:

```
    simple-cabal:              FAIL (0.07s)
      Finding Cradle
      Loading Cradle
      Initialise Flags (0.07s)
        Failed to parse result of calling cabal
        Config file path source is default config file.
        Config file /homeless-shelter/.cabal/config not found.
        Writing default configuration to /homeless-shelter/.cabal/config

        /homeless-shelter: createDirectory: permission denied (Permission denied)
```
