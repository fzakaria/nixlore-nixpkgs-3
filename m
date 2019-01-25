From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emby license change, now proprietary
Date: Fri, 25 Jan 2019 15:31:43 +0000
Message-ID: <51832.c457610997@nixpkgs.nixlore.dev>
In-Reply-To: <51832@nixpkgs.nixlore.dev>
References: <51832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51832#issuecomment-457610997
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin seems to gain traction, maybe we could package it ?
After a few try it will not be trivial to package it as it is a dotnet core app and there seems to be no generic builder for that purpose.

This might be useful: https://blog.lextudio.com/offline-publishing-asp-net-core-apps-cf22f45158af
There still need a way to fetch package from Nuget in a local repo

And Emby 4 is out which is closed source now
