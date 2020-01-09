From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Thu, 09 Jan 2020 04:09:48 +0000
Message-ID: <74893.c572375534@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-572375534
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the optional dependency on the proprietary `mkl` package pending some further investigation and just left the very simple, straightforward FOSS package build for now. This is the one Hydra will build and most users will want to use.  

I've also bumped it to the latest release and restricted it to 64-bit, per above suggestion.
