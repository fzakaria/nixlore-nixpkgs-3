From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Is adb really governed by the android sdk license?
Date: Fri, 04 Jan 2019 22:37:23 +0000
Message-ID: <53403.c451589659@nixpkgs.nixlore.dev>
In-Reply-To: <53403@nixpkgs.nixlore.dev>
References: <53403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53403#issuecomment-451589659
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a bit unfortunate, the source-code is actually free but Google's Android SDK is sadly proprietary.

https://wiki.debian.org/AndroidTools:
>The binaries for the Android SDK downloadable from Google have a proprietary license but the source code is free software so Debian is packaging it.

And AFAIK (didn't check the latest changes) we still don't build the components from the source-code (that would be great but unfortunately it's pretty difficult and AFAIK only Debian attempts to build them from the source-code).
