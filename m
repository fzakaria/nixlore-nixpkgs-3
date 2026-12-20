From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Sun, 20 Dec 2026 20:27:00 +0000
Message-ID: <604408.c7893955396@nixpkgs.nixlore.dev>
In-Reply-To: <604408@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#issuecomment-7893955396
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we'd prefer having it in precheck, as grayson has, if you don't mind. makes it more clear what it's for.

also, if you're not in a rush, mind targeting staging with this? the derivation has moved around a bit and will certainly cause conflicts during periodic merges if this is merged to master.
