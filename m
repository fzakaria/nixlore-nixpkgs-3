From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re2c failing to compile citing "suspicious ownership or permission"
Date: Fri, 13 Mar 2020 19:17:42 +0000
Message-ID: <82357.c598875250@nixpkgs.nixlore.dev>
In-Reply-To: <82357@nixpkgs.nixlore.dev>
References: <82357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82357#issuecomment-598875250
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-env -i re2c --option substitute false

For the record, I can't reproduce this with a single-user Nix 2.3.1 on macOS.
