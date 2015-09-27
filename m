From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 27 Sep 2015 05:59:57 +0000
Message-ID: <9680.c143522700@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-143522700
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: I'm curious about your plan for applications that need the presence of the `klauncher`
daemon (or any other daemon lauched by `kdeinit*`)? I'm currently blocked on this issue for fixing the kde4 `digikam` package (working on the video thumbnail generation plugin).
