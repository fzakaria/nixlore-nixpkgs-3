From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ignite: init at 0.2.1
Date: Tue, 14 Jan 2020 21:00:21 +0000
Message-ID: <77685.c574371807@nixpkgs.nixlore.dev>
In-Reply-To: <77685@nixpkgs.nixlore.dev>
References: <77685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77685#issuecomment-574371807
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain that including cudatoolkit is ideal since a package might depend on `pynvml` unconditionally and use its functionality to test for CUDA or something, but from the perspective of `pynvml` working correctly it seemed right.
