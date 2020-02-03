From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: fix buildImage
Date: Mon, 03 Feb 2020 20:07:14 +0000
Message-ID: <78945.c581594257@nixpkgs.nixlore.dev>
In-Reply-To: <78945@nixpkgs.nixlore.dev>
References: <78945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78945#issuecomment-581594257
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace sorry fixed bad copy paste. After build, if you have `programs.singularity.enable = true;`, can test with: `singularity run result`
