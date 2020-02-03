From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Plasma 5.17.5
Date: Mon, 03 Feb 2020 18:38:21 +0000
Message-ID: <79011.c581555522@nixpkgs.nixlore.dev>
In-Reply-To: <79011@nixpkgs.nixlore.dev>
References: <79011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79011#issuecomment-581555522
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the `plasma-workspace` build system appears to assume it's running in a Wayland or X session, so I hope that's not critical for the build... :man_facepalming:
