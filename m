From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 4.19
Date: Fri, 04 Jan 2019 15:41:12 +0000
Message-ID: <48828.c451479368@nixpkgs.nixlore.dev>
In-Reply-To: <48828@nixpkgs.nixlore.dev>
References: <48828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48828#issuecomment-451479368
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis Are you using dmcrypt by chance?  I'm also experiencing high CPU loads which make the system unresponsive (mainly when running `nixos-rebuild`).  This feels a lot like the issue described here: https://bugzilla.kernel.org/show_bug.cgi?id=199857
