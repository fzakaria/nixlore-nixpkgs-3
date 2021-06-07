From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove configurable Java support in browsers, or comment that it does not work?
Date: Mon, 07 Jun 2021 20:33:42 +0000
Message-ID: <84909.c856237977@nixpkgs.nixlore.dev>
In-Reply-To: <84909@nixpkgs.nixlore.dev>
References: <84909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84909#issuecomment-856237977
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the Java section of the Chromium page in the NixOS wiki:
https://nixos.wiki/index.php?title=Chromium&type=revision&diff=5826&oldid=5673

https://www.java.com/en/download/help/chrome.html states:
> The Java Plugin for web browsers relies on the cross-platform plugin architecture NPAPI, which had been supported by all major web browsers for over a decade. Google's Chrome version 45 and above have dropped support for NPAPI, and therefore Java Plugin do not work on these browsers anymore.

IIRC Java is being completely removed from Chromium (although last I've checked it was unfortunately still required for building on Linux... :o).

Edit: I also didn't see a Java related configuration option for Chromium anymore. Can we close this issue then?
