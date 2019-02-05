From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Tue, 05 Feb 2019 15:48:27 +0000
Message-ID: <11501.c460688636@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-460688636
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given

```
documentation.dev.enable = true;
environment.systemPackages = [ pkgs.manpages ];
```

I think this issue can be closed? Granted, it would be nice if those two options were more discoverable, but that's a more general issue.
