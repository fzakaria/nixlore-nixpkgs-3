From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 11:52:30 +0000
Message-ID: <15693.c221850287@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221850287
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate: wrappers should be used sparingly and preferably only to make the package _work_, not to fix behavior (that could easily be fixed or adapted by other, standard mechanisms, like shell init or PAM environment variables etc)
