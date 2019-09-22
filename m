From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sun, 22 Sep 2019 21:28:48 +0000
Message-ID: <65041.c533920337@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-533920337
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh -- looks like it's missing https://github.com/PythonCharmers/python-future (which is in nixpkgs), also six, pillow, and tensorboard (of course). These are imports I found from browsing the `torch.utils.tensorboard` source. Verifying the build now.
