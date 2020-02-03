From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-interactive-rebase-tool: remove patch
Date: Mon, 03 Feb 2020 02:18:14 +0000
Message-ID: <79138.c581210227@nixpkgs.nixlore.dev>
In-Reply-To: <79138@nixpkgs.nixlore.dev>
References: <79138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79138#issuecomment-581210227
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@masaeedu thank you for following up on this.  I've changed the checkPhase with `checkFlagsArray` and enabled it for darwin, I hope you don't mind.
