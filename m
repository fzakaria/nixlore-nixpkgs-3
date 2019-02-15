From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fujitsu Touchpad works only while ZFS supported
Date: Fri, 15 Feb 2019 08:13:34 +0000
Message-ID: <55806.c463947011@nixpkgs.nixlore.dev>
In-Reply-To: <55806@nixpkgs.nixlore.dev>
References: <55806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55806#issuecomment-463947011
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>* Now also add `networking.hostId = lib.mkDefault "8425e349";` because it doesn't build otherwise
>* Now it works, but why?

>This is *not* a joke.

The first question that comes to my mind — if you keep `hostId` but drop ZFS, does the tuochpad still work?
