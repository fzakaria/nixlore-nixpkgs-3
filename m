From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdesktop: enable credssp
Date: Wed, 22 Nov 2017 16:37:57 +0000
Message-ID: <31921.c346405613@nixpkgs.nixlore.dev>
In-Reply-To: <31921@nixpkgs.nixlore.dev>
References: <31921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31921#issuecomment-346405613
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I thought about making credssp optional, but it's enabled by default in configuration, and rdesktop isn't very useful without it.  It's probably not worth the complexity.  Same goes for making libgssglue modular.
