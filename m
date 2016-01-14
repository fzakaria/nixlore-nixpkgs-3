From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower needs modprobe
Date: Thu, 14 Jan 2016 16:40:46 +0000
Message-ID: <9611.c171695715@nixpkgs.nixlore.dev>
In-Reply-To: <9611@nixpkgs.nixlore.dev>
References: <9611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9611#issuecomment-171695715
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude as I mentioned above you can just set `powerManagement.cpuFreqGovernor` to one of the available govenors like:

``` nix
powerManagement.cpuFreqGovernor = "powersave";
```
