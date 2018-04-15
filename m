From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: uses packages from wrong kernel?
Date: Sun, 15 Apr 2018 16:50:35 +0000
Message-ID: <35157.c381420721@nixpkgs.nixlore.dev>
In-Reply-To: <35157@nixpkgs.nixlore.dev>
References: <35157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35157#issuecomment-381420721
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume the second line is meant to be:
````
nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
````
But not sure.
