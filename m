From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.15.0 -> 0.15.1
Date: Tue, 12 May 2020 01:33:32 +0000
Message-ID: <87622.c627055402@nixpkgs.nixlore.dev>
In-Reply-To: <87622@nixpkgs.nixlore.dev>
References: <87622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87622#issuecomment-627055402
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gave some sort of SSL certificate error, as though it didn’t have access to the system certificate store (due to sandboxing) or the Nix certificate store. But I didn’t go digging, I just confirmed that it was reproducible until I turned off the sandbox.
