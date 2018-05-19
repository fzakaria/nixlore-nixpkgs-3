From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: move setEnvironment stuff to zprofile
Date: Sat, 19 May 2018 08:27:17 +0000
Message-ID: <40223.c390389306@nixpkgs.nixlore.dev>
In-Reply-To: <40223@nixpkgs.nixlore.dev>
References: <40223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40223#issuecomment-390389306
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break non-interactive-, non-login-shells (e.g. ssh): https://github.com/NixOS/nixpkgs/pull/40759
