From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winstone: drop package and service
Date: Tue, 14 May 2019 20:36:45 +0000
Message-ID: <61512.c492399970@nixpkgs.nixlore.dev>
In-Reply-To: <61512@nixpkgs.nixlore.dev>
References: <61512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61512#issuecomment-492399970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add at least a `mkRemovedOption` for `.enable` and replace the attributes with `throw "This is unmaintained"` or so? I'm not a fan of removing things without a trace.
