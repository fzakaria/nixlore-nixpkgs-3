From: "severen" <severen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapta-gtk-theme: 3.21.2 -> 3.21.3.1
Date: Tue, 21 Jun 2016 11:45:20 +0000
Message-ID: <16392.c227415968@nixpkgs.nixlore.dev>
In-Reply-To: <16392@nixpkgs.nixlore.dev>
References: <16392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16392#issuecomment-227415968
X-GitHub-Login: severen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, turns out there are some new dependencies that have been introduced, turns I'll have to package the Ruby sass package as well so that I can add it as a dependency.

Any recommendations on what the package name should be for the Sass RubyGem package? ruby-sass?
