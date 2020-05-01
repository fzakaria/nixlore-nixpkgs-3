From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] docker-containers module: add wanted-by option
Date: Fri, 01 May 2020 15:31:56 +0000
Message-ID: <86481.c622435506@nixpkgs.nixlore.dev>
In-Reply-To: <86481@nixpkgs.nixlore.dev>
References: <86481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86481#issuecomment-622435506
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone with a similar problem: I'm currently using `systemd.services.docker-myContainer.wantedBy = lib.mkForce [];` as a workaround.
