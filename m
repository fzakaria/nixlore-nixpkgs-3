From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Sun, 29 Dec 2019 01:36:02 +0000
Message-ID: <76624.c569465716@nixpkgs.nixlore.dev>
In-Reply-To: <76624@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#issuecomment-569465716
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a rough look so far but this looks like a `vscode-with-extensions` but just with mutable directories so that extensions can work without "heavy" patching instead of a `vscodeWithConfiguration` (which refers to the configuration file `settings.json` at first glance to me).
