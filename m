From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Mon, 13 Mar 2017 03:18:26 +0000
Message-ID: <23769.c286006633@nixpkgs.nixlore.dev>
In-Reply-To: <23769@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#issuecomment-286006633
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, is DT_NEEDED meant to be used with absolute paths? My intuition says you're just supposed to have filenames there and let the rpath sort out the location.
