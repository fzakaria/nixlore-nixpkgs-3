From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Tue, 14 Jan 2020 09:52:06 +0000
Message-ID: <70910.c574092848@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-574092848
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no `libtensorflow` :(. I am not sure that the situation will improve anytime soon, so perhaps it's time to move to 2.1, since some large libraries now expect >= 2 (e.g. Hugging Face transformers).

We have just switched to PyTorch for new projects :(.
