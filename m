From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Add pyobjc to nixpkgs
Date: Tue, 16 May 2017 18:07:08 +0000
Message-ID: <21829.c301866442@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829#issuecomment-301866442
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten stuck on it and the reason I needed pyobjc (for Transmission) is not really necessary now that we have the GTK backend working on macOS. It was never working correctly anyway. Anybody can work off of this if they will need it.
