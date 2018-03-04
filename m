From: "mattywillo" <mattywillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mopidy.enable = true; fails
Date: Sun, 04 Mar 2018 16:09:00 +0000
Message-ID: <36205.c370240812@nixpkgs.nixlore.dev>
In-Reply-To: <36205@nixpkgs.nixlore.dev>
References: <36205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36205#issuecomment-370240812
X-GitHub-Login: mattywillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten this working locally by creating a local copy of the mopidy service module from master, still using 17.09 packages, tested local files and spotify.

So it seems all that's necessary is 85b84527f636c60bd8c0f0567bb471d491fb5a89
