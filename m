From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find Firefox in GNOME on Fedora
Date: Thu, 27 Oct 2016 22:21:23 +0000
Message-ID: <19934.c256786643@nixpkgs.nixlore.dev>
In-Reply-To: <19934@nixpkgs.nixlore.dev>
References: <19934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19934#issuecomment-256786643
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I already tried using the colon-separation trick: 

```
export XDG_DATA_DIRS=${XDG_DATA_DIRS}:/home/siddharthist/.nix-profile/share
```
