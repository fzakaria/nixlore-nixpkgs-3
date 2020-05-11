From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Mon, 11 May 2020 14:26:34 +0000
Message-ID: <86291.c626735500@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-626735500
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add "--enable-guest-agent" to the configure flags to always build the guest agent? That would allow us to not change too many things about the current assumptions of the derivation.  @Robertof can you test whether your build problems go away when you add that flag to the array around line 105?
