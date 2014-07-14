From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have nix-env ignore special files within source trees
Date: Mon, 14 Jul 2014 07:33:35 +0000
Message-ID: <3265.c48872396@nixpkgs.nixlore.dev>
In-Reply-To: <3265@nixpkgs.nixlore.dev>
References: <3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3265#issuecomment-48872396
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use builtins.filterSource.
