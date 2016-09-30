From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module supplicant.nix: fix: restarting of supplicant after resume
Date: Fri, 30 Sep 2016 11:33:46 +0000
Message-ID: <19093.c250722843@nixpkgs.nixlore.dev>
In-Reply-To: <19093@nixpkgs.nixlore.dev>
References: <19093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19093#issuecomment-250722843
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this will fix my issue. wpa-supplicant _does_ restart after resume, but shortly after resume my card goes away and then comes back a few seconds later. When it goes away, so does the supplicant, and then it doesn't come back when the card does.
