From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-iris: 3.14.2 -> 3.16.3
Date: Mon, 16 Apr 2018 21:05:44 +0000
Message-ID: <39011.c381749252@nixpkgs.nixlore.dev>
In-Reply-To: <39011@nixpkgs.nixlore.dev>
References: <39011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39011#issuecomment-381749252
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mopidy-iris now depends on Tornado, I've added it to build inputs along with a small patch that makes it build properly.
