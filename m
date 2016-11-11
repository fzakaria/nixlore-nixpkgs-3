From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saxonb: Use sha256
Date: Fri, 11 Nov 2016 03:30:18 +0000
Message-ID: <20333.c259872698@nixpkgs.nixlore.dev>
In-Reply-To: <20333@nixpkgs.nixlore.dev>
References: <20333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20333#issuecomment-259872698
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest `sha256`. It'll still take a universe lifetime to brute force, but doesn't overflow screens and code reviews 😄 

I think we should mostly use `sha512` for when other sources provide the hashes like firefox.
