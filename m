From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Tue, 15 May 2018 11:52:56 +0000
Message-ID: <40522.c389139541@nixpkgs.nixlore.dev>
In-Reply-To: <40522@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#issuecomment-389139541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji thanks a lot for your feedback!

> This takes quite long on my local machine because the service starts up slowly. May time out on Hydra. But let's see before we make this more complicated.

Unfortunately yes, it takes some time to start the `nexus` service (especially the first time in a new environment).
But you're right, let's see how it works on Hydra and then check if we have to improve the test :)
