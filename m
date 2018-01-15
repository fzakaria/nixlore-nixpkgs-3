From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Mon, 15 Jan 2018 02:14:53 +0000
Message-ID: <33813.c357566072@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-357566072
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite excited to see some improvements on the kernel as it's the most annoying software to work with on nixos. Getting rid of crossplatform-specific code makes patching easir (I have some patches to handle the kernel config in a simpler way but I could not upstream them because they didn't support cross-platform).
Could your rebase this so that I can test it please ?
