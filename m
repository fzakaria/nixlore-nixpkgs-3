From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS in kernel support.
Date: Mon, 15 Oct 2012 17:14:30 +0000
Message-ID: <145.c9453177@nixpkgs.nixlore.dev>
In-Reply-To: <145@nixpkgs.nixlore.dev>
References: <145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145#issuecomment-9453177
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alan Cox does not seem to agree on the module part.
He recently warned nvidia about this. As nvidia does not build their driver into the kernel, but distribute a separate module, I guess this is similar and still counts as a derived work.
http://linux.slashdot.org/story/12/10/11/1918251/alan-cox-to-nvidia-you-cant-use-dma-buf
