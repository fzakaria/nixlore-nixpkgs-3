From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.56 -> 0.9.58
Date: Wed, 06 Feb 2019 11:28:52 +0000
Message-ID: <55322.c460990712@nixpkgs.nixlore.dev>
In-Reply-To: <55322@nixpkgs.nixlore.dev>
References: <55322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55322#issuecomment-460990712
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it using
```
nix-review pr 55322
```

Problem is that firejail needs a sticky bit. So I could only test it using `sudo firejail`. I tested that with some parameters, and it worked fine.

Don't know if this is enough, to merge this pull-request.
