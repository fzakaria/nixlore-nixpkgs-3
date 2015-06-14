From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unstable] rebuild fails on current unstable channel
Date: Sun, 14 Jun 2015 13:50:57 +0000
Message-ID: <8325.c111827998@nixpkgs.nixlore.dev>
In-Reply-To: <8325@nixpkgs.nixlore.dev>
References: <8325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8325#issuecomment-111827998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you specify which derivation actually failed? I can't see that from your jumble of outputs, except that it's something that's in your system path. (I personally use `-Q` to get a better overview of what actually fails, and then I inspect logs of individual derivations separately.)
