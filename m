From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Fri, 05 Apr 2019 00:54:37 +0000
Message-ID: <58963.c480113422@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480113422
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 told me that `postInstall = "echo ${which} > $out/nix-support/ugly-hack";` could be a dirty workaround and in fact, it works!
