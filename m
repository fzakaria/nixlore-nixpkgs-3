From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymol: init at 1.8.4
Date: Tue, 21 Feb 2017 21:21:29 +0000
Message-ID: <23007.c281484569@nixpkgs.nixlore.dev>
In-Reply-To: <23007@nixpkgs.nixlore.dev>
References: <23007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23007#issuecomment-281484569
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Applied buildPhytonApplication, and added license, a bit more detailed description as well as the website. Although I still doubt that it will build on Mac.

Note: This version of PyMol does not utilises Python megawidgets, as I could not find this package on nixpkgs. It doesn't cause any problem:

>  7. Python megawidgets (Pmw -- only required for the "external" GUI)
