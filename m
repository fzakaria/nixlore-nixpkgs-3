From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird doesn't start with grsecurity enabled
Date: Fri, 14 Oct 2016 13:19:17 +0000
Message-ID: <19403.c253796785@nixpkgs.nixlore.dev>
In-Reply-To: <19403@nixpkgs.nixlore.dev>
References: <19403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19403#issuecomment-253796785
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd have to remount it read-write, as in `mount -o remount,rw /nix/store`, but it's not something I recommend doing :)
