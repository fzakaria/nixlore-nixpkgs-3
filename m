From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-hangouts: init at hg-2016-07-17
Date: Wed, 20 Jul 2016 04:46:59 +0000
Message-ID: <17032.c233837195@nixpkgs.nixlore.dev>
In-Reply-To: <17032@nixpkgs.nixlore.dev>
References: <17032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17032#issuecomment-233837195
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed version/name. Usage is e.g. `(pidgin-with-plugins.override { plugins = [ purple-hangouts ]; })`, per standard for pidgin plugins.
