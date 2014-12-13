From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Sat, 13 Dec 2014 14:07:11 +0000
Message-ID: <5283.c66877353@nixpkgs.nixlore.dev>
In-Reply-To: <5283@nixpkgs.nixlore.dev>
References: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283#issuecomment-66877353
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is going to be more painful than what it seems. We still don't know if every old virtualbox usage works after the hardening has landed. I suggest to remove virtualbox hardening from 14.12, and let it settle in master for future backport in 14.12 cc @iElectric
