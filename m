From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual says nixos-install won't prompt for root password if mutableUsers is false, but 18.03.132217 is asking for root password
Date: Fri, 16 Nov 2018 05:05:16 +0000
Message-ID: <39915.c439283302@nixpkgs.nixlore.dev>
In-Reply-To: <39915@nixpkgs.nixlore.dev>
References: <39915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39915#issuecomment-439283302
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new flag helps now.

Also just wanted people to know that if you do set no root password, and you don't set any users, you'll install an OS that cannot be logged in at all. So either set a temporary root password that you can later delete, or enable mingetty to autologin.
