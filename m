From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: Remove staticDir and templatesDir
Date: Sun, 20 Sep 2015 16:53:32 +0000
Message-ID: <9962.c141810754@nixpkgs.nixlore.dev>
In-Reply-To: <9962@nixpkgs.nixlore.dev>
References: <9962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9962#issuecomment-141810754
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Disclaimer, I don't know about gitit.)  I see that there are config
options defined for those, and that the options are used in the
generated config file and the systemd service, but strangely, they're
hard-coded.  It conflicts if you try to set it without your patch,
right?  If so, looks fine to me, but I'd recommend setting `default`
attributes for `staticDir` and `templatesDir` to what they were
previously fixed to.
