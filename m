From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkIf is broken, modules get unexpected arguments
Date: Wed, 29 Apr 2015 21:03:41 +0000
Message-ID: <7488.c97585113@nixpkgs.nixlore.dev>
In-Reply-To: <7488@nixpkgs.nixlore.dev>
References: <7488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7488#issuecomment-97585113
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij, otherwise, you can use `if … then … else …` instead of `mkIf … …`.
