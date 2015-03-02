From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Rust compiler
Date: Mon, 02 Mar 2015 18:46:48 +0000
Message-ID: <6623.c76777214@nixpkgs.nixlore.dev>
In-Reply-To: <6623@nixpkgs.nixlore.dev>
References: <6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6623#issuecomment-76777214
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed this and will push a new commit once I confirm everything is building. The problem was that I was building racer locally, and not racerRust. Oops. :grimacing:
