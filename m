From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Thu, 28 Apr 2022 11:02:12 +0000
Message-ID: <73095.c1112069436@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-1112069436
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That or not installing the unit at all and adding a `preStart="udevadm settle";` where needed, instead.
