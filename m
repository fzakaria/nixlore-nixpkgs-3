From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servant-auth-server: fix darwin build
Date: Sun, 12 May 2019 16:41:43 +0000
Message-ID: <61383.c491610589@nixpkgs.nixlore.dev>
In-Reply-To: <61383@nixpkgs.nixlore.dev>
References: <61383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61383#issuecomment-491610589
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this override is still needed:

https://github.com/NixOS/nixpkgs/commit/d69cc779b520ea74a5b52fa5691f3f8fd7fe9cf3#diff-607a8b2e94748382228f44039b753cf0
