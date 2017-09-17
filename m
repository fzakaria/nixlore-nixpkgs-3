From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Sun, 17 Sep 2017 09:43:41 +0000
Message-ID: <29414.c330032555@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-330032555
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should link to the environment used in spamd from /etc/spamassassin so you can just use that.

Yes, either that, or install we install wrapped binaries into the system environment. Both approaches work fine, but creating the symlink is probably easier.
