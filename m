From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Sat, 22 Sep 2018 18:15:44 +0000
Message-ID: <10381.c423763135@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-423763135
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issues with WiFi; `modprobe -r b43 ssb wl; modprobe wl` resolved that. But that's getting off topic. With the new installer's entries for opting in/out of `nomodeset`, I think this can be considered resolved.
