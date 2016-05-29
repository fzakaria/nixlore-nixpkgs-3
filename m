From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bins: init at 1.1.29 (plus perl dependencies)
Date: Sun, 29 May 2016 19:08:55 +0000
Message-ID: <15550.c222377195@nixpkgs.nixlore.dev>
In-Reply-To: <15550@nixpkgs.nixlore.dev>
References: <15550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15550#issuecomment-222377195
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `cb1e09ad` cleans up several things.  In particular it turns out that `libxml_perl` was already present, just not under the (wrong) name I was expecting.  Also fixed the license typo that Travis CI was complaining about.
