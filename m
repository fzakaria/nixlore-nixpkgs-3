From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] home-assistant: mark as insecure
Date: Tue, 17 Jul 2018 13:08:12 +0000
Message-ID: <43660.c405575421@nixpkgs.nixlore.dev>
In-Reply-To: <43660@nixpkgs.nixlore.dev>
References: <43660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43660#issuecomment-405575421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43660&attempt_id=400d377c-7d4b-4435-983a-b270f072cd28)

The following builds were skipped because they don't evaluate on x86_64-linux: home-assistant

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "homeassistant-0.65.5"
       ];
     }



```
