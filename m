From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Thu, 02 Aug 2018 01:05:28 +0000
Message-ID: <44292.c409772337@nixpkgs.nixlore.dev>
In-Reply-To: <44292@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#issuecomment-409772337
X-GitHub-Login: mankyKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to account for all the suggestions and just make the script more portable and robust. Thanks for the tip about the nix-shell shebang, that's awesome! 

My sh-fu isn't the best, but I think these changes have made it much more reliable. :+1:
