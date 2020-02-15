From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Sat, 15 Feb 2020 20:13:44 +0000
Message-ID: <64922.c586637331@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-586637331
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a set of best practices for stateVersion?  Specifically, it'd be nice to know if it should always be set and should be part of the release channel update process.  I haven't seen this recommendation in the past, but I'll look at the current upgrade documentation.  It sounds like clarifying the use of this variable is the missing piece of this and related issues.
