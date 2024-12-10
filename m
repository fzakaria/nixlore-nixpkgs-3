From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use nix-prefetch-git on a private repository over HTTPS
Date: Tue, 10 Dec 2024 21:13:02 +0000
Message-ID: <71246.c2532903245@nixpkgs.nixlore.dev>
In-Reply-To: <71246@nixpkgs.nixlore.dev>
References: <71246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71246#issuecomment-2532903245
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a `.netrc` file, exporting `NETRC=/path/to/.netrc` seems to work
