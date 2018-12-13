From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-session: add wrapGAppsHook
Date: Thu, 13 Dec 2018 09:13:24 +0000
Message-ID: <42159.c446895573@nixpkgs.nixlore.dev>
In-Reply-To: <42159@nixpkgs.nixlore.dev>
References: <42159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42159#issuecomment-446895573
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now fixed in https://github.com/NixOS/nixpkgs/pull/44497/commits/d54bfa8f4114a64747a6165c21599a5cc036e91a. Not sure how I missed this PR, might've helped to figure out that it was `libexec/gnome-session-binary` that needed wrapping earlier.
