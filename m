From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keras
Date: Wed, 16 Dec 2026 13:28:16 +0000
Message-ID: <602552.c7772323861@nixpkgs.nixlore.dev>
In-Reply-To: <602552@nixpkgs.nixlore.dev>
References: <602552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602552#issuecomment-7772323861
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216132816.xM-5OvP5SAThGXtUvoObeduqGtJaMZkOGyXLmq8d1Uc@z>

I have had to rebuild keras as i have torch overriden to enable vulkan - and both of my builders are big little architectures versus hydra which i assume isnt? - which would explain why it is fine on hydra but fails locally
