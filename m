From: "skullcrushercmd" <skullcrushercmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableACME without SSL can result in wrong certificate being served
Date: Fri, 13 Sep 2024 02:01:55 +0000
Message-ID: <23711.c2347897605@nixpkgs.nixlore.dev>
In-Reply-To: <23711@nixpkgs.nixlore.dev>
References: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711#issuecomment-2347897605
X-GitHub-Login: skullcrushercmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to use forcessl so I decided to not include it and found out that it's serving the wrong certificate for the domain I specified which kina sucks. Dunno what to do ab it other than manually configure it
