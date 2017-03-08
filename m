From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iproute2's buildFlags do not reference the derivation
Date: Wed, 08 Mar 2017 12:52:31 +0000
Message-ID: <23625.c285032736@nixpkgs.nixlore.dev>
In-Reply-To: <23625@nixpkgs.nixlore.dev>
References: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625#issuecomment-285032736
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging up the commit. I figured it might have been intentional, and wanted to see why it was done. Out of curiosity, why can't this be reverted when it is integrated? Isn't where the configuration is located opaque to the user anyway?

In the meantime, I've worked around this by overriding the build flags. For anyone else running into the same problem, there's a description of [how to do that here](http://nixos.org/nixos/manual/index.html#sec-customising-packages).
