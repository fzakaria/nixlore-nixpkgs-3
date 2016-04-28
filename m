From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: wrong path fallout from multiple outputs
Date: Thu, 28 Apr 2016 14:08:28 +0000
Message-ID: <15049.c215434929@nixpkgs.nixlore.dev>
In-Reply-To: <15049@nixpkgs.nixlore.dev>
References: <15049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15049#issuecomment-215434929
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, `master` doesn't have `getBin` yet. I've reverted the patch from master for now; staging looks nearly finished building so I expect the merge will be done soon.
