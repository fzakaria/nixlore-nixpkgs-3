From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: Set THELOUNGE_HOME environment variable
Date: Fri, 01 May 2020 13:21:26 +0000
Message-ID: <70318.c622385502@nixpkgs.nixlore.dev>
In-Reply-To: <70318@nixpkgs.nixlore.dev>
References: <70318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70318#issuecomment-622385502
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! That said, I've just looked at the current state of this PR, and it looks to me like you could revert the changes in nixos/modules/services/networking/thelounge.nix now that the correct path is being set right into the CLI tools :)
