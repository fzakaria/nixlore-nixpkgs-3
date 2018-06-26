From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 15:55:55 +0000
Message-ID: <42609.c400363905@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400363905
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which isn't too bad since on macOS that should be there even if you don't have Xcode installed, though it might prompt you to install the Command Line Developer Tools for Xcode package.

If these Command Line Developer Tools are required to build `bazel`, they should be listed as a dependency IMO. However, this may prevent ofborg and hydra builds since they're probably unfree.

@matthewbauer how should we handle this?
