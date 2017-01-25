From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheWrapper broken
Date: Wed, 25 Jan 2017 00:27:42 +0000
Message-ID: <21984.c274983462@nixpkgs.nixlore.dev>
In-Reply-To: <21984@nixpkgs.nixlore.dev>
References: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984#issuecomment-274983462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
while evaluating ‘override’ at /home/testagent/project1/nixpkgs/lib/customisation.nix:60:20, called from /home/testagent/project1/ecobuild/override.nix:7:31:
```
That seems to be something else unrelated? I don't want to say its ok to break back-compat on whatever you wrote there, but just to minimize this further can you take that out of the picture? Maybe use config file instead of nixos's `nixpkgs.config` too.
