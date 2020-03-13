From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: Error first init mysql databases
Date: Fri, 13 Mar 2020 09:46:19 +0000
Message-ID: <82428.c598637785@nixpkgs.nixlore.dev>
In-Reply-To: <82428@nixpkgs.nixlore.dev>
References: <82428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82428#issuecomment-598637785
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting @Izorkin! Any of the `ensureDatabases`, `ensureUsers`, `initialDatabases`, ` initialScript` options require a client so I'm guessing the best we can do is document this.

Any other ideas @flokli?
