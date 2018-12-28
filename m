From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: allow configure compression algorithm + cleanups
Date: Fri, 28 Dec 2018 00:51:49 +0000
Message-ID: <52991.c450264367@nixpkgs.nixlore.dev>
In-Reply-To: <52991@nixpkgs.nixlore.dev>
References: <52991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52991#issuecomment-450264367
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace yeah, according to gist https://gist.github.com/asssaf/f9bef956a755e67ed742e3265765e48d it is possible to do only with udev. However I'm not sure udev solution will apply required changes when options are changed. For example, when you change compressor and rebuild system, does it rebuild zram devices with new algo?
