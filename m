From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riemann should produce an executable `riemann` command
Date: Mon, 05 Dec 2016 19:10:04 +0000
Message-ID: <20821.c264946220@nixpkgs.nixlore.dev>
In-Reply-To: <20821@nixpkgs.nixlore.dev>
References: <20821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20821#issuecomment-264946220
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further inspection, the Riemann distribution actually comes with a Bash script to launch it, we're just not including it in the derivation output.
