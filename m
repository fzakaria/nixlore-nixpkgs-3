From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transient R test failure on hydra 18.09
Date: Sun, 20 Jan 2019 21:30:21 +0000
Message-ID: <51516.c455904200@nixpkgs.nixlore.dev>
In-Reply-To: <51516@nixpkgs.nixlore.dev>
References: <51516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51516#issuecomment-455904200
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this (or some other transient issue, I don't remember if its the same error as last time) *did* re-surface:
https://hydra.nixos.org/build/87573949

This time the log is backed up [here](https://gist.github.com/timokau/de5a63968bb5da9fc5adbf159752721a) in case of a restart on hydra.
