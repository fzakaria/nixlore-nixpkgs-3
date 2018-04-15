From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: change to root directory after chroot
Date: Sun, 15 Apr 2018 18:44:07 +0000
Message-ID: <38962.r112247193@nixpkgs.nixlore.dev>
In-Reply-To: <38962@nixpkgs.nixlore.dev>
References: <38962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38962#pullrequestreview-112247193
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`chdir` after `chroot` is always a good idea.

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
