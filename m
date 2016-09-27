From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Tue, 27 Sep 2016 09:37:00 +0000
Message-ID: <18981.c249815831@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249815831
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the nicest solution is to let KDE take the internal locks as is pointed out here: https://bugzilla.redhat.com/show_bug.cgi?id=910240#c2

As long as NixOS is not taking care of it, I think it should at least be documented on NixOS wiki that either KDE's or systemd's power manager must be used to not conflict with each other.

How should I/we proceed with this?
