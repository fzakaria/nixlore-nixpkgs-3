From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Mon, 18 May 2020 17:20:15 +0000
Message-ID: <87979.c630323988@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-630323988
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think it's best to explicitly limit the scope to stuff from `sway/contrib/`  
otherwise we risk creating a recommended set of `sway` related utilities, and get questions like, "why isn't `swaylock-effects` included in this"  
if we want to do that, it can include `sway-contrib`

how about this? https://github.com/NixOS/nixpkgs/compare/master...evils:sway-contrib
