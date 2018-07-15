From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 12.0.90041 -> 13.1.3026
Date: Sun, 15 Jul 2018 09:41:42 +0000
Message-ID: <39579.c405079340@nixpkgs.nixlore.dev>
In-Reply-To: <39579@nixpkgs.nixlore.dev>
References: <39579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39579#issuecomment-405079340
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are known issues in nixpkgs with mixing muitiple versions of qt5 on your system (for example #17448 and issues referenced from there). In particular, this can happen when you try to use a qt5 app from master/unstable (qt 5.11.1) on a NixOS 18.03 system (qt 5.10). It should work if your system is fully built on master or unstable.

Could that be the issue you experience?
