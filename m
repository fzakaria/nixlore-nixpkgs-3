From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: init at 0.5.0
Date: Wed, 14 Feb 2018 01:34:04 +0000
Message-ID: <34904.c365466189@nixpkgs.nixlore.dev>
In-Reply-To: <34904@nixpkgs.nixlore.dev>
References: <34904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34904#issuecomment-365466189
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah dang, I developed for `nixos-17.09` and rebased to master without a thought that the app may break. My quick fix builds, but the binary segfaults on start. I will close and reopen if I ever find a fix for that.
