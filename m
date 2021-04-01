From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Thu, 01 Apr 2021 21:16:54 +0000
Message-ID: <57477.c812177582@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-812177582
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an anecdote, but evaluating my not particularly big NixOS configuration defined with flakes takes over 1 GB of RAM and ~20 seconds just to evaluate on my aarch64 device...

If NixOS is to be usable on all devices, this is a major blocker IMO.
