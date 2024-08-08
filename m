From: "nsauerfpe" <nsauerfpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pdfpc on macOS gives "Could not acquire DBus bus"
Date: Thu, 08 Aug 2024 18:11:17 +0000
Message-ID: <29224.c2276393046@nixpkgs.nixlore.dev>
In-Reply-To: <29224@nixpkgs.nixlore.dev>
References: <29224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29224#issuecomment-2276393046
X-GitHub-Login: nsauerfpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue, installed via homebrew. I am trying on multiple monitors and the presentation view shows up on alternate with no presenter view anywhere.
> 
> Have tried on two external monitors, and one external and main laptop screen (simulating presenting).

Disregard from me as well. Similar issue as adelbertc, but I think its important so I will explain.

In mac if you have "system settings > desktop and dock > prefer tabs when opening documents" set to always. This will force pdfpc to open the presentation and presenter view in a tabs of the same window, it will then fullscreen this window so you cant see the tabs. This setting seems to also make -w option no longer work.

Turn this to never and everything works as intended.
