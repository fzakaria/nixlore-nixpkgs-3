From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: init at 0.8.0
Date: Tue, 07 Jan 2020 15:21:53 +0000
Message-ID: <76997.c571632517@nixpkgs.nixlore.dev>
In-Reply-To: <76997@nixpkgs.nixlore.dev>
References: <76997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76997#issuecomment-571632517
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing with a Pytorch dependency (even without CUDA enabled in the config) will evaluate on Hydra  due to a default dependency on Intel MKL.
