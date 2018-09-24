From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.10 -> 5.11
Date: Mon, 24 Sep 2018 12:48:14 +0000
Message-ID: <41095.c423962783@nixpkgs.nixlore.dev>
In-Reply-To: <41095@nixpkgs.nixlore.dev>
References: <41095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41095#issuecomment-423962783
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need qtwebengine/qtwebkit for Mac OS?

I don't know who "we" refers to in this scenario, but as a Nix-on-Darwin user at work, I need qtwebkit to build capybara-webkit, which we use for running headless integration/acceptance tests on our web app.  So personally I'd welcome it if this can be made to work
