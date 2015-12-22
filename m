From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve slurm service configuration
Date: Tue, 22 Dec 2015 14:07:56 +0000
Message-ID: <11870.c166625521@nixpkgs.nixlore.dev>
In-Reply-To: <11870@nixpkgs.nixlore.dev>
References: <11870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11870#issuecomment-166625521
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lancelotsix if you need slurm utilities to know where the conf file is, you can use the existing wrapper machinery to wrap the individual utilities and set an environment variable for them
