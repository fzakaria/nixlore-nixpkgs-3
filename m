From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 07:31:14 +0000
Message-ID: <15693.c221797998@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221797998
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`XDG_RUNTIME_DIR` is not the same as `TMP` - it is intended for
sockets, pid files and so on.
