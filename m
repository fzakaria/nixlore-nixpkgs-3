From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Sun, 10 Jun 2018 14:57:40 +0000
Message-ID: <39536.c396055618@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-396055618
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't seem simpler than the current `cp -R`. 
To sum up the requested change would be to default back to /etc/iproute2 (and even remove the configurability).  @volth feel free to open a PR, else I can do it.
