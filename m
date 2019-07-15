From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty fails with: [ERROR] pw not found
Date: Mon, 15 Jul 2019 14:03:38 +0000
Message-ID: <64666.c511415694@nixpkgs.nixlore.dev>
In-Reply-To: <64666@nixpkgs.nixlore.dev>
References: <64666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64666#issuecomment-511415694
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From #64665. I have in my `~/.bashrc`:
```
export LD_PRELOAD=/lib/x86_64-linux-gnu/libnss_sss.so.2
```
According to @rhajdacki this solved the issue.
