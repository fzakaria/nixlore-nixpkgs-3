From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ati_drivers_x11: patch for kernel 4.7+
Date: Mon, 24 Oct 2016 23:41:13 +0000
Message-ID: <19810.c255896529@nixpkgs.nixlore.dev>
In-Reply-To: <19810@nixpkgs.nixlore.dev>
References: <19810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19810#issuecomment-255896529
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Yet another case of binary ATI drivers lagging behind kernel API changes.

Hey, Matt!

Thank you so much for the contribution, and keeping these up to date. I know how frustrating it is to find out after the fact that kernel updates have broken your drivers, I've had the same experience with the nvidia drivers myself.

If you would like, you could add yourself as a maintainer to the package, and when we get a kernel update you'll get an email when the package fails. Then you woudl know before you try and upgrade, and give you a chance to patch it sooner. This would be a huge help if you're willing.

Thank you for the patch!
