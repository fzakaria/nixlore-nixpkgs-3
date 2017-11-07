From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: update to 2.4
Date: Tue, 07 Nov 2017 09:11:09 +0000
Message-ID: <31343.c342419989@nixpkgs.nixlore.dev>
In-Reply-To: <31343@nixpkgs.nixlore.dev>
References: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343#issuecomment-342419989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like `makeWrapper --prefix : ${coreutils}/bin` should do the job.
