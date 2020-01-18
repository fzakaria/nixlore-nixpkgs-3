From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't resume after hibernate
Date: Sat, 18 Jan 2020 16:46:40 +0000
Message-ID: <77584.c575916512@nixpkgs.nixlore.dev>
In-Reply-To: <77584@nixpkgs.nixlore.dev>
References: <77584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77584#issuecomment-575916512
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bakhtiyar,

Your swap devices aren't listed in titanium.nix. Could you try again after adding them? I understand you have only `/dev/nvme0n1p2` right?

Failing that, can you try setting `boot.resumeDevice` to what seems appropriate and trying again?
