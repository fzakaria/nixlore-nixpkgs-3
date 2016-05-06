From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipython updates
Date: Fri, 06 May 2016 08:04:31 +0000
Message-ID: <15249.c217375271@nixpkgs.nixlore.dev>
In-Reply-To: <15249@nixpkgs.nixlore.dev>
References: <15249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15249#issuecomment-217375271
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this will work because notebook 4.2 depends on `entrypoint`, which is the reason I went after flit/wheel installing :-)

Installing flit/wheel: https://github.com/NixOS/nixpkgs/pull/15010
