From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcache udev rules not installed outside initrd
Date: Thu, 01 Jun 2017 21:50:25 +0000
Message-ID: <26281.c305630919@nixpkgs.nixlore.dev>
In-Reply-To: <26281@nixpkgs.nixlore.dev>
References: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281#issuecomment-305630919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/bjornfor/nixpkgs/tree/bcache-udev-rules, but it doesn't seem to work. I still have no symlinks to bcache devices under ```/dev/disk/by-*```.
