From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 20:38:56 +0000
Message-ID: <19698.c255459382@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255459382
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts the changes to `linuxPackages` & related nixos module options didn't land in master until after 16.09 was released. The patch was under development for quite a while so it's probably been amended over and over again, retaining the original commit date.

Unfortunately, the new code is a bit too dense for me to quickly ascertain exactly what is happening, so I'd have to trace it out, perhaps over the weekend, but @cstrahan knows better than I how it's supposed to work. Until then I can only suggest switching to 16.09 or reverting locally.
