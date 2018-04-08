From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sun, 08 Apr 2018 20:06:12 +0000
Message-ID: <38522.c379578435@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-379578435
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this (apparently) has no negative impact on today's use in NixOS and Nixpkgs I'd say that its an interesting change that might be well worth experimenting with in non-Nixpkgs projects that use the NixOS module system. Of course, I'm personally thinking about Home Manager here.

I'm also liking nbp's idea of adding a new attribute for the library set but would like the ability to test both variants.

I should also add that I'm partial to this change also on purely esthetic grounds; the symmetry it adds is quite nice :-)
