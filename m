From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethrun: init at 0.1.0
Date: Fri, 21 Apr 2017 09:19:18 +0000
Message-ID: <24819.c296139164@nixpkgs.nixlore.dev>
In-Reply-To: <24819@nixpkgs.nixlore.dev>
References: <24819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24819#issuecomment-296139164
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty weird that there seem to be two different hashes. @bennofs and Travis both get the `0grf3` hash, but I and some other person on reddit get the `14x8p` hash.

Beyond that problem is the problem that Rust packages with Cargo dependencies from GitHub don't work in the sandbox (I think).
