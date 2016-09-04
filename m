From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git push: signing failed: agent refused operation
Date: Sun, 04 Sep 2016 16:09:43 +0000
Message-ID: <18293.c244611950@nixpkgs.nixlore.dev>
In-Reply-To: <18293@nixpkgs.nixlore.dev>
References: <18293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18293#issuecomment-244611950
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ pkill gpg-agent` solved the problem.
