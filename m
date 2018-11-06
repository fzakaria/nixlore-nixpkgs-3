From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Tue, 06 Nov 2018 20:16:31 +0000
Message-ID: <46846.c436393554@nixpkgs.nixlore.dev>
In-Reply-To: <46846@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#issuecomment-436393554
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it would actually work well, considering also the Python dependencies.
In any case, you can have it like this but set `platforms = []` so Hydra won't build it.
