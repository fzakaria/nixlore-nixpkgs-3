From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbsm build is slightly impure
Date: Sun, 09 Sep 2018 20:49:42 +0000
Message-ID: <46429.c419744042@nixpkgs.nixlore.dev>
In-Reply-To: <46429@nixpkgs.nixlore.dev>
References: <46429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46429#issuecomment-419744042
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that is something we can probably create a PR for at https://github.com/openbsm/openbsm.

IIRC openbsm is just needed for one of the system_cmds like login or something. We can probably disable it just to get things working.
