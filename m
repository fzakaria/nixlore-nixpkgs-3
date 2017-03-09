From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.27 -> 2.28
Date: Thu, 09 Mar 2017 14:54:06 +0000
Message-ID: <23591.c285372991@nixpkgs.nixlore.dev>
In-Reply-To: <23591@nixpkgs.nixlore.dev>
References: <23591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23591#issuecomment-285372991
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks useful:

```
* Add support for locating separate debug info files using the build-id
  method, where the separate file has a name based upon the build-id of
  the original file.
```

Nix, the package manager, already comes with file, I saw recently.
