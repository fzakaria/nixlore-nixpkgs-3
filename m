From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson support for clang broken
Date: Thu, 03 May 2018 20:34:25 +0000
Message-ID: <39936.c386427822@nixpkgs.nixlore.dev>
In-Reply-To: <39936@nixpkgs.nixlore.dev>
References: <39936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39936#issuecomment-386427822
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On closer examination I see that what's happening is that the meson package hardcodes the stdenv it's built with, therefore breaking use targeting any other stdenv. Was this intended?
