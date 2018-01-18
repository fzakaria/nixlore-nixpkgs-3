From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.perf doesn't build on unstable
Date: Thu, 18 Jan 2018 16:13:58 +0000
Message-ID: <34013.c358696331@nixpkgs.nixlore.dev>
In-Reply-To: <34013@nixpkgs.nixlore.dev>
References: <34013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34013#issuecomment-358696331
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected to 92083c3f404620b1e0260946f3330848fdbc1e6b (as the first "bad commit").

cc https://github.com/NixOS/nixpkgs/pull/33813
