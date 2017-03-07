From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service tries to run even for DISPLAY-less users
Date: Tue, 07 Mar 2017 21:42:24 +0000
Message-ID: <17858.c284868783@nixpkgs.nixlore.dev>
In-Reply-To: <17858@nixpkgs.nixlore.dev>
References: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858#issuecomment-284868783
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that for systemd 232 upwards, `graphical-session.target` is the user equivalent for `graphical.target`, but I think we're some ways away from that being quite viable (you can't just add stuff to it). There's some discussion about this elsewhere on the issue tracker, I believe, but I can't find it right now.
