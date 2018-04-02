From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine requires unfree libspotify to build
Date: Mon, 02 Apr 2018 18:37:27 +0000
Message-ID: <38315.c378005295@nixpkgs.nixlore.dev>
In-Reply-To: <38315@nixpkgs.nixlore.dev>
References: <38315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38315#issuecomment-378005295
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can even set it to only enable spotify when "config.allowUnfree" is true.

Related: clementine-player/Clementine#5619
