From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] Pale Moon
Date: Tue, 20 Dec 2016 20:58:36 +0000
Message-ID: <20693.c268357939@nixpkgs.nixlore.dev>
In-Reply-To: <20693@nixpkgs.nixlore.dev>
References: <20693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20693#issuecomment-268357939
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj do you want to create a branch? I sounds like this could be a large package so maybe set in meta:

```
hydraPlatforms = stdenv.lib.platforms.none; 
```
