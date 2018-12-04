From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add XDG sounds module
Date: Tue, 04 Dec 2018 19:29:45 +0000
Message-ID: <51518.c444227088@nixpkgs.nixlore.dev>
In-Reply-To: <51518@nixpkgs.nixlore.dev>
References: <51518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51518#issuecomment-444227088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing to see If this resolves things.

Edit: Actually I think my issue was unrelated to this since I was already doing 
```
environment.pathsToLink = [ 
  "/share" 
];
```
