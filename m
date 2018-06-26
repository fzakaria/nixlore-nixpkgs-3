From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: Also install dunstify
Date: Tue, 26 Jun 2018 10:54:06 +0000
Message-ID: <42579.c400266122@nixpkgs.nixlore.dev>
In-Reply-To: <42579@nixpkgs.nixlore.dev>
References: <42579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42579#issuecomment-400266122
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider to put this behind an option flag as it is not guaranteed to build with every version of libnotify which is why upstream does not build and install it by default.
