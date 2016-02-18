From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads could use an option to designate primary monitor
Date: Thu, 18 Feb 2016 19:24:21 +0000
Message-ID: <7463.c185875311@nixpkgs.nixlore.dev>
In-Reply-To: <7463@nixpkgs.nixlore.dev>
References: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463#issuecomment-185875311
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it's possible to set it but only on the first monitor:

``` nix
{
  services.x11.monitorSection = ''
 Option      "Primary" "true"
'';
}
```
