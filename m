From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage breaks with docker 1.12.1
Date: Fri, 04 Nov 2016 08:53:37 +0000
Message-ID: <19477.c258374586@nixpkgs.nixlore.dev>
In-Reply-To: <19477@nixpkgs.nixlore.dev>
References: <19477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19477#issuecomment-258374586
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I refactored my layer configuration somewhat because it wasn't ideal and the problem went away. Sadly that did not bring me closer to understanding the root cause. I would have to spend some more time to create a minimal reproducible example.

I do wonder if docker does indeed not support layers to have identical paths. If the paths are indeed identical meaning the files are identical then one would think that this shouldn't be a problem ...
