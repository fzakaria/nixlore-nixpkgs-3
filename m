From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorgserver / modesetting DDX built without Glamor support
Date: Thu, 28 Jul 2016 23:21:51 +0000
Message-ID: <17327.c236053798@nixpkgs.nixlore.dev>
In-Reply-To: <17327@nixpkgs.nixlore.dev>
References: <17327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17327#issuecomment-236053798
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Probably not? The modesetting DDX may support the hardware better than the intel one, but I don't think the lack of Glamor support would actively cause bugs. Glamor just provides 2D hardware acceleration.
