From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sun, 31 Mar 2019 20:45:27 +0000
Message-ID: <58588.c478381469@nixpkgs.nixlore.dev>
In-Reply-To: <58588@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#issuecomment-478381469
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shazow from your checkout:

```
⇒  nix-build nixos/release.nix -A manual.x86_64-linux
⇒  cd result
⇒  python3 -m http.server
```

Access `http://localhost:8000/share/doc/nixos/release-notes.html#sec-release-19.09-notable-changes` in your browser
