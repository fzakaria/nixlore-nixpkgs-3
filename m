From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build
Date: Sun, 11 Aug 2019 14:45:14 +0000
Message-ID: <66229.c520233871@nixpkgs.nixlore.dev>
In-Reply-To: <66229@nixpkgs.nixlore.dev>
References: <66229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66229#issuecomment-520233871
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work without #65399 fix ?
> 
> Here it fails with
> 
> ```
> $ calibre
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Aborted
> ```

I checked and it appears to be wrapped correctly, though I decided to make it a little cleaner #66483
