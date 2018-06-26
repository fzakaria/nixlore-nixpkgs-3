From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] 1password: check binary code signature during build
Date: Tue, 26 Jun 2018 16:10:34 +0000
Message-ID: <42580.c400370189@nixpkgs.nixlore.dev>
In-Reply-To: <42580@nixpkgs.nixlore.dev>
References: <42580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42580#issuecomment-400370189
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These things always come down to "you gotta trust something in the beginning". 
 Still better than trusting a sha256 on a TOFU basis because the public keys, as opposed to sha256 hashes, are typically long-term and rarely change. Makes it more likely that attacks will be spotted.
