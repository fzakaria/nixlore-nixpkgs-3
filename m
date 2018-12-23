From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux server exits when display-manager.service restarts
Date: Sun, 23 Dec 2018 01:23:23 +0000
Message-ID: <26687.c449607886@nixpkgs.nixlore.dev>
In-Reply-To: <26687@nixpkgs.nixlore.dev>
References: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687#issuecomment-449607886
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem does still exist in 18.09 with lightdm as display manager. If you configure slim as dm, tmux session survive a dm restart..
