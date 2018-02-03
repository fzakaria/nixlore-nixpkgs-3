From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 23:39:16 +0000
Message-ID: <34387.c362866341@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362866341
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it makes sense to parallelize that. But I always thought tar archives keep metadata like the modified timestamp intact, isn't that normally the case?
