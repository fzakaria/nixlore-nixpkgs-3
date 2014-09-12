From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Fri, 12 Sep 2014 20:23:35 +0000
Message-ID: <3833.c55455920@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-55455920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I don't think the delays really matter, as Hydra is very busy anyway.

I did not attempt to check the dependencies, I think. It seems the bootstrapping process should check them automatically, as they break so easily.
