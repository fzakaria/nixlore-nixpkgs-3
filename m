From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Sun, 26 Jan 2014 20:11:22 +0000
Message-ID: <1576.c33328659@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576#issuecomment-33328659
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm closing this pull request because I just found out that the Zsh module generates the wrong `/etc/zshenv` and `/etc/zprofile` files anyway. Maybe I'll submit a new request once I have that fixed.
