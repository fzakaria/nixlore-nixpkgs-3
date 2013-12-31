From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Tue, 31 Dec 2013 00:43:41 +0000
Message-ID: <1432.c31378294@nixpkgs.nixlore.dev>
In-Reply-To: <1432@nixpkgs.nixlore.dev>
References: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432#issuecomment-31378294
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303, my mistake on the link to kernel.org, it was supposed to be specific to the bonding driver.

As for the ifenslave tool. It is supposed to be built as part of the kernel package. I was under the impression the easiest way to access it was through the already built busybox, but I could add code to the kernel to spin off a derivation just for ifenslave,
