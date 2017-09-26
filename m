From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selecting python interpreter in PyCharm is slow
Date: Tue, 26 Sep 2017 16:19:50 +0000
Message-ID: <29803.c332253530@nixpkgs.nixlore.dev>
In-Reply-To: <29803@nixpkgs.nixlore.dev>
References: <29803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29803#issuecomment-332253530
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding whether or not this is a NixOS issue or not, fact is that NixOS uses the filesystem in a way that not many applications can cope with. 

As another example: `dolphin /nix/store` doesn't display a single file within 30 seconds. 

One could say that HDDs are not supported on NixOS. I.e., you are required to buy a high IOPS device in order to use NixOS, but otherwise this is undesirable.
