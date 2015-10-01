From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: Use soundtouch
Date: Thu, 01 Oct 2015 19:19:03 +0000
Message-ID: <10142.c144821684@nixpkgs.nixlore.dev>
In-Reply-To: <10142@nixpkgs.nixlore.dev>
References: <10142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10142#issuecomment-144821684
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it build successfully on another computer (also NixOS x86_64 in VirtualBox) on unstable channel.

it is this feature, right? that works as known from OS X.
![bildschirmfoto 2015-10-01 um 20 17 48](https://cloud.githubusercontent.com/assets/91113/10230094/b8b7680c-687b-11e5-8ecf-e449e02a0eaa.png)

i tried again on the first computer and every time i get that errors. the strange thing is that they have the same amount of RAM and build using the same configuration.nix. only this is using 15.09 channel. i tried to update to unstable but i don't get a session after login. i also tried with 4 GB instead of 2 GB of RAM. i think this will be a problem on my site that no one could ever reproduce.
