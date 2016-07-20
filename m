From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Wed, 20 Jul 2016 08:59:18 +0000
Message-ID: <15361.c233892542@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-233892542
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was installing it for the first time (a year ago) I left everything as default (see the first post). Download dir is `/var/lib/transmission/Downloads`. It has permissions, but does not work. If I chown the permissions to the same transmission:transmission it starts working. When I reboot, it does not work again. It worked like a charm until the 15.9->16.03 upgrade.
