From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devede broken on 19.03
Date: Thu, 16 May 2019 02:13:49 +0000
Message-ID: <61578.c492889821@nixpkgs.nixlore.dev>
In-Reply-To: <61578@nixpkgs.nixlore.dev>
References: <61578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61578#issuecomment-492889821
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse See https://github.com/NixOS/nixpkgs/issues/56943.

You need to disable `strictDeps` like the commits that reference the issue until we can fix it.
