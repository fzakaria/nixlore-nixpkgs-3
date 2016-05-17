From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 17 May 2016 12:47:58 +0000
Message-ID: <15361.c219706930@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-219706930
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be some old state left in /var/lib/transmission?

But it works fine when i run it manually (under root!)...
su transmission -c 'transmission-daemon -f' 
says "This account is currently not available."...
