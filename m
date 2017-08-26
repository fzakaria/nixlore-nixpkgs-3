From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce plugins aren't found on reboot
Date: Sat, 26 Aug 2017 16:06:54 +0000
Message-ID: <27339.c325141852@nixpkgs.nixlore.dev>
In-Reply-To: <27339@nixpkgs.nixlore.dev>
References: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339#issuecomment-325141852
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I eventually discovered why this was, and it was entirely me - at some point I'd lost the mounting of `/boot`, so my new profiles were going into a different folder than the one I was booting from. So I was always booting into an old profile and then switching to the new one. PEBCAK.
