From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Wed, 16 Oct 2019 11:40:19 +0000
Message-ID: <71091.c542659530@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-542659530
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so ancient as you might think. Here is an IF authoring [system](https://github.com/instead-hub/instead) released in October (!) which by default uses GTK2. I've encountered enough of such things. Sure, they are not as widespread as Firefox, but which programming languages are (except JS)?

BTW, search for `GTK2_GDKCONFIG_INCLUDE_DIR` in Nixpkgs and there are too much of it for my tastes.
