From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dua: init at 2.1.5
Date: Wed, 03 Jul 2019 10:49:00 +0000
Message-ID: <63656.c508043011@nixpkgs.nixlore.dev>
In-Reply-To: <63656@nixpkgs.nixlore.dev>
References: <63656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63656#issuecomment-508043011
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse hm, I assumed this is only called dua-cli because it would otherwise conflict on crates.io with another package called dua. The binary is also called dua and it only ever referred to as dua except for the repo/rust library name.

It's up to you. I don't mind changing it.
