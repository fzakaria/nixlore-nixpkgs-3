From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 11:04:13 +0000
Message-ID: <38754.c380413333@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380413333
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I personally wouldn't bother with that patch. It won't be needed for the next release of GAP (which should appear shortly), and it's really only needed because SAGE uses GAP in weird ways (and packages it's own GAP anyway) -- most people don't close stderr!
