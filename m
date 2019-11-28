From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 19:14:24 +0000
Message-ID: <74389.c559587078@nixpkgs.nixlore.dev>
In-Reply-To: <74389@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#issuecomment-559587078
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the commit message should reflect the install path (what you put into nix-build), so your commit should be "{package path}: {message}":

in your case:
```
python3Packages.tesserocr: init at 2.5.0
```
