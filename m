From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults because of gdk-pixbuf
Date: Fri, 01 Feb 2019 14:12:04 +0000
Message-ID: <55048.c459734792@nixpkgs.nixlore.dev>
In-Reply-To: <55048@nixpkgs.nixlore.dev>
References: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048#issuecomment-459734792
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately adding `wrapGAppsHook`to `nativeBuildInputs` does not seem to fix the problem.
