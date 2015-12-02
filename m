From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 22:05:54 +0000
Message-ID: <11408.c161448488@nixpkgs.nixlore.dev>
In-Reply-To: <11408@nixpkgs.nixlore.dev>
References: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408#issuecomment-161448488
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets worse. Containers with `privateNetwork = false` don't start on my physical machine, but they _do_ start in the VM.
