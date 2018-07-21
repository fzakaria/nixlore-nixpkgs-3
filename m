From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #43811 jdk updates (help needed)
Date: Sat, 21 Jul 2018 10:07:14 +0000
Message-ID: <43842.c406785329@nixpkgs.nixlore.dev>
In-Reply-To: <43842@nixpkgs.nixlore.dev>
References: <43842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43842#issuecomment-406785329
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I know about the option, but the way the oraclejdks are set up, this would require duplicating the content of the general package since it has no meta parameterization or passthrough.
