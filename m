From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: 1.1.0 -> 1.3
Date: Sat, 25 Mar 2017 02:23:10 +0000
Message-ID: <24272.c289182020@nixpkgs.nixlore.dev>
In-Reply-To: <24272@nixpkgs.nixlore.dev>
References: <24272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24272#issuecomment-289182020
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does work. I logged many hours with this version (on NixOS 16.09) a couple months ago. I don't have time to do the same kind of ‘testing’ right now for master or NixOS 17.03, but I encourage you to give it a try and let me know if there are any problems on your end. I don't expect the one you've described, although I have experienced occasional segfaults in the middle of use (not enough to get me to throw my controller in frustration or anything, I mean like once or twice over the course of a few days with hours of play on each).

I can confirm that it does not segfault on startup, though. I tested that far last night with this very branch. The GUI opens and looks and behaves like it's supposed to.
