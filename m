From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Kernel version mismatch
Date: Fri, 01 Aug 2014 15:14:14 +0000
Message-ID: <3427.c50896050@nixpkgs.nixlore.dev>
In-Reply-To: <3427@nixpkgs.nixlore.dev>
References: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-50896050
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder; I need to update the latest kernel patches and whatnot soon (hopefully today)

@vcunat is right that you're far better off using `master` as opposed to `release-14.04`, since it has a lot of improvements to actually make things usable. Hopefully there will be prebuilt kernel packages soon as well.
