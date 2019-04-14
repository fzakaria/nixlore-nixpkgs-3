From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Sun, 14 Apr 2019 01:59:47 +0000
Message-ID: <58362.r226375450@nixpkgs.nixlore.dev>
In-Reply-To: <58362@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#pullrequestreview-226375450
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In the `$out/bin` folder there are many perl files, ~~most~~ some of which fail to execute as they cannot find the perl modules they depend on.

- plot_2d.pl requires Image::Magick
- FET.pl requires Text::NSP::Measures::2D::Fisher::right and clstr_list.pl
- clstr_list_sort.pl and clstr_list.pl require Storable
