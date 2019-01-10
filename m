From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Thu, 10 Jan 2019 14:32:20 +0000
Message-ID: <53751.c453115538@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453115538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue might've been triggered by the last staging-next merge be1c03dda, based on when it's started.  I would normally suspect something change increasing memory requirements, but I can't see any spike in metrics on master: https://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-charts
