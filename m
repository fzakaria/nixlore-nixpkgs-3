From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found executable is not available
Date: Sat, 09 Sep 2017 14:27:04 +0000
Message-ID: <29143.c328280536@nixpkgs.nixlore.dev>
In-Reply-To: <29143@nixpkgs.nixlore.dev>
References: <29143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29143#issuecomment-328280536
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with `programs.command-not-found.enable = true;` (without the `config.` prefix)? That would seem to be working for me on the same nixpkgs revision.
