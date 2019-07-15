From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ssh fails with: No user exists for uid 17342423423
Date: Mon, 15 Jul 2019 13:52:37 +0000
Message-ID: <64665.c511411309@nixpkgs.nixlore.dev>
In-Reply-To: <64665@nixpkgs.nixlore.dev>
References: <64665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64665#issuecomment-511411309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have in my `~/.bashrc`:
```
export LD_PRELOAD=/lib/x86_64-linux-gnu/libnss_sss.so.2
```
