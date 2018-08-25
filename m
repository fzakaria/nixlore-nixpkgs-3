From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2017.3.1 -> 2018.2.2
Date: Sat, 25 Aug 2018 11:46:42 +0000
Message-ID: <45487.c415963701@nixpkgs.nixlore.dev>
In-Reply-To: <45487@nixpkgs.nixlore.dev>
References: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487#issuecomment-415963701
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my nixos-unstable system: 
```
$ fgfs
ObjectWrapperManager::addCompressor(): 'null' already exists.
ObjectWrapperManager::addCompressor(): 'zlib' already exists.
Segmentation fault
```

I'm afraid I have no idea how to fix this. Don't use these packages myself...
