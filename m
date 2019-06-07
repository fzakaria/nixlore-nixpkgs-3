From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g2o: build g2o_viewer, libqglviewer: 2.6.3 -> 2.7.1
Date: Fri, 07 Jun 2019 22:23:15 +0000
Message-ID: <61655.c500057701@nixpkgs.nixlore.dev>
In-Reply-To: <61655@nixpkgs.nixlore.dev>
References: <61655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61655#issuecomment-500057701
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled `separateDebugInfo` for g2o because I needed it for debugging and I don't see any reason not to.

It turns out that I don't really need the Qt4 version of libqglviewer, so I think this PR is ready to be merged if it looks good to others.
