From: "gavinfernandes2012" <gavinfernandes2012@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Mon, 10 Sep 2018 13:30:18 +0000
Message-ID: <40165.c419912424@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-419912424
X-GitHub-Login: gavinfernandes2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this on unstable as well : 19.03pre151837.ca2ba44cab4 (Koi)
Neither 
```
mkdir -p ~/.nix-defexpr/channels
``` 
nor 
```
ln -s /var/empty ~/.nix-defexpr/channels
```
silences it.
