From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 11:42:34 +0000
Message-ID: <15432.c219020777@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219020777
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xonsh uses which to check for a git binary, the current package does not express that dependency, and thus xonsh will crash if run on a system where which is not installed.
