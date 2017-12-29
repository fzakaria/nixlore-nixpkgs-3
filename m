From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Fri, 29 Dec 2017 01:55:24 +0000
Message-ID: <30330.c354386485@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#issuecomment-354386485
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few minor nitpicks:

a) the documentation at the top isn't correct - it isn't taken verbatim but adapted from
b) the spacing is odd - sometimes you have no blank lines between attributes and others (like inside the ```installPhase```) you have extra blank lines
