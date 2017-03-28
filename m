From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitmap fonts renamed with FreeType 2.7 update
Date: Tue, 28 Mar 2017 14:10:08 +0000
Message-ID: <24377.c289782025@nixpkgs.nixlore.dev>
In-Reply-To: <24377@nixpkgs.nixlore.dev>
References: <24377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24377#issuecomment-289782025
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! We don't even need that commit per-se, we can just forcibly disable the configuration option to prevent changes in the future. (It is fairly simple to enable or disable FreeType options with `sed`.) I can take care of this, but it will have to go into staging because it's a mass-rebuild.
