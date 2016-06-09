From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] io: 2013.12.04 -> 2015.11.11
Date: Thu, 09 Jun 2016 10:32:41 +0000
Message-ID: <16061.c224858138@nixpkgs.nixlore.dev>
In-Reply-To: <16061@nixpkgs.nixlore.dev>
References: <16061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16061#issuecomment-224858138
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm there is something odd here I think. I have a 4G NixOS box I use for Nix development, where I can build and install this package. However, when I try installing it on a VM, with 12G, the memory use rapidly claims as you mentioned, and fails on IoAsyncRequestInit.c generation. Not sure why this is happening. Putting this on hold until I can understand what is happening.
