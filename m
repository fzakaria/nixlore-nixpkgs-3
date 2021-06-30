From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RMariaDB fails to build
Date: Wed, 30 Jun 2021 16:40:57 +0000
Message-ID: <62412.c871562963@nixpkgs.nixlore.dev>
In-Reply-To: <62412@nixpkgs.nixlore.dev>
References: <62412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62412#issuecomment-871562963
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime (20.09 at least), you have to use `self.mariadb-connector-c.dev` instead of `self.mariadb.connector-c.dev`.
