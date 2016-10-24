From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmad: init at HEAD
Date: Mon, 24 Oct 2016 17:14:25 +0000
Message-ID: <19831.c255804086@nixpkgs.nixlore.dev>
In-Reply-To: <19831@nixpkgs.nixlore.dev>
References: <19831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19831#issuecomment-255804086
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anything that does not have proper releases, we use the `-unstable` suffix on the package. (https://nixos.org/nixpkgs/manual/#chap-submitting-changes section 10.2).
I would also suggest building this with sandboxing turned on.
