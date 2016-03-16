From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with NixOS 15.09 installation on a Hyper-V Generation 2 VM on Windows 10 64-Bit
Date: Wed, 16 Mar 2016 20:08:38 +0000
Message-ID: <13971.c197524610@nixpkgs.nixlore.dev>
In-Reply-To: <13971@nixpkgs.nixlore.dev>
References: <13971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13971#issuecomment-197524610
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm missing something, the required kernel modules still aren't loaded by default, so you'd have to build your own iso.

https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-162539673
