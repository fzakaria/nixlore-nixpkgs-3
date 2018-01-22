From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] kernel doc: explain how to configure custom kernel
Date: Mon, 22 Jan 2018 04:59:29 +0000
Message-ID: <29944.c359325620@nixpkgs.nixlore.dev>
In-Reply-To: <29944@nixpkgs.nixlore.dev>
References: <29944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29944#issuecomment-359325620
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My intent is to document the current way of customizing kernels but I would rather improve the situation.

@Ericson2314 I am very eager to ease kernel customization. My main question that remains unanswered (https://github.com/NixOS/nixpkgs/issues/2296): nixos generates first the config and then restarts the process (unpacking/patching) for the kernel compilation. Would it be ok to generate the config on the go instead ? Or does that break some workflow ?
