From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sun, 12 May 2019 22:57:55 +0000
Message-ID: <57608.c491636404@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-491636404
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Sorry, I’ll rephrase: without `"-Dsyslog=enabled"` you can only store logs as a plain file. With the option enabled, you can chose between a file and syslog.~
Nevermind, this changed in 0.21.3, now systemd is taken into account so this option isn’t needed.
