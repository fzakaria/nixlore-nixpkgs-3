From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Thu, 26 Apr 2018 22:14:48 +0000
Message-ID: <36620.c384805485@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-384805485
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While rebuilding sage with this update applied, I noticed that `mpfi` needs to be updated too. Those two libraries seem to be tightly connected, so I created a PR updating them together: #39578
