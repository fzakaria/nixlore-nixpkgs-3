From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.0 -> 6.1.2
Date: Sat, 23 Mar 2019 20:07:06 +0000
Message-ID: <58061.c475900468@nixpkgs.nixlore.dev>
In-Reply-To: <58061@nixpkgs.nixlore.dev>
References: <58061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58061#issuecomment-475900468
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse correct, forgot to remove that. It runs fine on mine, I have testing it just using 

```
nix-shell -I nixpkgs=nixpkgs/ -p sweethome3d.application
```

And then running it. That the application is very slow and almost unuseable in general (even before update), is another thing. :)
