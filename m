From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: fix missing sidebar icons on macOS
Date: Thu, 07 May 2026 21:06:56 +0000
Message-ID: <514651.rc3204698965@nixpkgs.nixlore.dev>
In-Reply-To: <514651@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651#discussion_r3204698965
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260507210656.--FmUui8vHwdvZ7LVsIFeamJYfnbdmXLbpR4C3FlHLI@z>

> diff --git a/pkgs/by-name/gd/gdk-pixbuf/queryloaders-darwin-dylib.patch b/pkgs/by-name/gd/gdk-pixbuf/queryloaders-darwin-dylib.patch

Where's this patch from? Ideally we'd upstream it and use fetchpatch on that contribution until it's mainlined. We could carry it around in nixpkgs, but that usually requires some evidence of upstream rejection / staleness.
