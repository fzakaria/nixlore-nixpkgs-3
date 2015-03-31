From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fix Darwin build
Date: Tue, 31 Mar 2015 20:53:51 +0000
Message-ID: <7112.c88240990@nixpkgs.nixlore.dev>
In-Reply-To: <7112@nixpkgs.nixlore.dev>
References: <7112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7112#issuecomment-88240990
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Already tried `libintOrNull`, no luck. Also FYI `libintOrNull` is actually a synonym for `gettext`, which is already a build input. I'll try the other suggestion and report back in a minute. Thanks!
