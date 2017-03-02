From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Thu, 02 Mar 2017 15:38:09 +0000
Message-ID: <23363.c283687752@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-283687752
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With systemd 232 we have ```graphical-session.target``` and ```graphical-session-pre.target``` user targets but those are not being used yet. That's the proper place to put redshift.
