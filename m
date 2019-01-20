From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coredns: How to handle manual deps in parallel to vendored deps
Date: Sun, 20 Jan 2019 12:28:46 +0000
Message-ID: <54369.c455862447@nixpkgs.nixlore.dev>
In-Reply-To: <54369@nixpkgs.nixlore.dev>
References: <54369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54369#issuecomment-455862447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do they use go's plugin mechanism or do they conditionally load those plugins when the build tags are set?
