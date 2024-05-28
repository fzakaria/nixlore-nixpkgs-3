From: "Horiodino" <Horiodino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Tue, 28 May 2024 14:58:26 +0000
Message-ID: <32732.c2135446196@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-2135446196
X-GitHub-Login: Horiodino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```cat /etc/nix/netrc
machine github.com
  login horiodino
  password hash
machine github.org.com
  login horiodino
  password hash
```
