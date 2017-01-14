From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Sat, 14 Jan 2017 19:33:35 +0000
Message-ID: <21742.c272647346@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-272647346
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Thank you!

Could this be a problem with enabling more codegen units than there are available cores? I don't know how many cores the Hydra builders have available, but I'm sure it varies. That might explain why it works for you. I will check some different settings when I have time, but for now I'm only just learning Rust! 😃
