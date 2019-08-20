From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Tue, 20 Aug 2019 05:14:49 +0000
Message-ID: <58207.c522856362@nixpkgs.nixlore.dev>
In-Reply-To: <58207@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#issuecomment-522856362
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep BLCR seems like a good candidate for removal: `# BLCR version 0.8.6 should works with linux kernel up to version 3.17.x`. 
Merging hopefully it doesn't break stuff :s
