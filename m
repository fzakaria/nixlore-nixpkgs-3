From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 29 Feb 2016 12:31:00 +0000
Message-ID: <4210.c190192585@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-190192585
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c did you manage to migrate?

Well, we still need to do something about repstopdf (I currently have
just a dirty hack in my system). As for the disser package we could just
declare it broken upstream (I cannot build my thesis with TeXLive from 
last week's master, but fortunately I don't really need to rebuild it 
now anyway).
