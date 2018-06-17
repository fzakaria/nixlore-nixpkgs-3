From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sun, 17 Jun 2018 00:24:01 +0000
Message-ID: <42075.c397846410@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397846410
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing pulseaudio from the dependencies list and trying Lutris in a VM, I got some logs from it when trying to install Battlefield 1.
https://hastebin.com/ejukifeqep.rb

Still seems to be missing an sha1sum utility.

It did not wipe my /home folder, making me think somehow it could've been something else. Still unsure.
