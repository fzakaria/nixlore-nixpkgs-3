From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE: "Lock screen" not working
Date: Fri, 18 Jun 2021 09:09:43 +0000
Message-ID: <38493.c863886863@nixpkgs.nixlore.dev>
In-Reply-To: <38493@nixpkgs.nixlore.dev>
References: <38493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38493#issuecomment-863886863
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to the comment above about the LockCommand and it someone stumbles upon this issue in the future, the xfce default locker is lightlocker.
If you want to use that, then add the package in your nixos config and set the LockCommand to `light-locker-command -l`
Btw @davidak, pantheon does have a lightlocker installed by default, could the same be done for xfce?
