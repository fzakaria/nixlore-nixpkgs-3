From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Sun, 08 Apr 2018 05:52:02 +0000
Message-ID: <38578.c379522759@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-379522759
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really need it, they are currently included in the attribute ```darwin.shell_cmds``` but I doubt it works on Linux.
