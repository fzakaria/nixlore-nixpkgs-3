From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avahi-daemon is stopped after suspend/resume cycle
Date: Fri, 14 Oct 2016 07:42:07 +0000
Message-ID: <19525.c253731328@nixpkgs.nixlore.dev>
In-Reply-To: <19525@nixpkgs.nixlore.dev>
References: <19525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19525#issuecomment-253731328
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but I do not think that "restarting after resume" is a concept that can be cleanly implemented with systemd units. So the question is: why do we need to restart after resume?
