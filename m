From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove unnecessary patch
Date: Thu, 05 Apr 2018 06:58:04 +0000
Message-ID: <38066.c378838618@nixpkgs.nixlore.dev>
In-Reply-To: <38066@nixpkgs.nixlore.dev>
References: <38066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38066#issuecomment-378838618
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I would erase only that part that I've erased in this pull request. The remaining part of that patch disables the update checker by default and offers a command line switch to enable it. That's good. (Normally Calibre does the other way around.)
