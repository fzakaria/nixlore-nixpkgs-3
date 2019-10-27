From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sun, 27 Oct 2019 01:06:03 +0000
Message-ID: <72038.c546652613@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#issuecomment-546652613
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to do this other than `platforms = stdenv.lib.intersectLists platforms.linux platforms.x86_64;`?
