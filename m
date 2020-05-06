From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: MS
Date: Wed, 06 May 2020 21:30:30 +0000
Message-ID: <87064.c624901598@nixpkgs.nixlore.dev>
In-Reply-To: <87064@nixpkgs.nixlore.dev>
References: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064#issuecomment-624901598
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's an executable, you should probably use a wrapper. 

I would assume that there is a setting (provided by the extension) that allows you to set DOTNET_ROOT, in which you can manage your vscode configuration through Nix.
