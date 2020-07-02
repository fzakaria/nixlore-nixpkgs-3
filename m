From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia optimus: display-manager restarts on system upgrades
Date: Thu, 02 Jul 2020 15:33:31 +0000
Message-ID: <86123.c653076874@nixpkgs.nixlore.dev>
In-Reply-To: <86123@nixpkgs.nixlore.dev>
References: <86123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86123#issuecomment-653076874
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Remeber you have no X process listed in nvidia-smi output, while I has it listed? https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-526897651 
It may be related to why you have no this issue
