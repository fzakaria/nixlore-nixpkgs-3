From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine requires unfree libspotify to build
Date: Mon, 02 Apr 2018 11:13:13 +0000
Message-ID: <38315.c377909045@nixpkgs.nixlore.dev>
In-Reply-To: <38315@nixpkgs.nixlore.dev>
References: <38315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-377909045
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix disallows the installation of unfree packages by default. As explained in the error message you have to explicitly allow Nix to install unfree software.
