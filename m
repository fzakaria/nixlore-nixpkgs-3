From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The URL to the Nix expression linked from the package list is broken
Date: Sun, 31 Jan 2016 19:35:29 +0000
Message-ID: <12729.c177594482@nixpkgs.nixlore.dev>
In-Reply-To: <12729@nixpkgs.nixlore.dev>
References: <12729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12729#issuecomment-177594482
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I assumed they were all broken. Try searching for `lapack`. You'll get some `atlas` and `lapack` results. If you click on any of them, there's stuff like

```
Nix expression: pkgs/development/libraries/science/math/atlas/default.nix
```

And although the path displayed to the user is correct, the underlying hyperlink takes us to a broken GitHub URL.
