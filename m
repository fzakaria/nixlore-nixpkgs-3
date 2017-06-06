From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: init at 3.4.0
Date: Tue, 06 Jun 2017 08:33:31 +0000
Message-ID: <26408.c306419143@nixpkgs.nixlore.dev>
In-Reply-To: <26408@nixpkgs.nixlore.dev>
References: <26408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26408#issuecomment-306419143
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for making the fixes. May I ask, what is the purpose of `wrapGAppsHook` here? I thought `wrapGAppsHook` was related to GTK/GNOME apps but this is Qt app, so I'm probably misunderstanding something.
