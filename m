From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 Present windows feature is broken
Date: Sun, 12 Aug 2018 17:44:02 +0000
Message-ID: <44542.c412359468@nixpkgs.nixlore.dev>
In-Reply-To: <44542@nixpkgs.nixlore.dev>
References: <44542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44542#issuecomment-412359468
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compositor was not enabled. After enabling it, present windows was disabled(!). Then I enabled present windows again, logged out, logged in and it worked. Not sure whether logging in and out is required. I use the OpenGL 3.1 backend. 

This is a fairly bad user-experience bug. The only sane way I can see this working is that enabling Present Windows should automatically enable the compositor (perhaps with some message).  

I'd love to be able to configure such things via NixOS, such that I never have to navigate their silly widgets ever again for every computer I use. 

Thanks for making my use of Plasma5 normal again, @HappyEnte.
