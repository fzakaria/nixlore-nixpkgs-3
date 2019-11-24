From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chessx fails to start `because it could not find or load the Qt platform plugin "xcb" in "".`
Date: Sun, 24 Nov 2019 12:24:49 +0000
Message-ID: <74020.c557883601@nixpkgs.nixlore.dev>
In-Reply-To: <74020@nixpkgs.nixlore.dev>
References: <74020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74020#issuecomment-557883601
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `How does a channel update` at https://howoldis.herokuapp.com for how changes move to a channel. 

If you want to be able to run the fixed program now you can do 
```
nix run -f https://github.com/NixOS/nixpkgs/archive/release-19.09.tar.gz chessx
nix-env -f https://github.com/NixOS/nixpkgs/archive/release-19.09.tar.gz -iA chessx
```
