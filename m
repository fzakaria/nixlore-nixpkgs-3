From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: prefer local wakatime
Date: Mon, 16 Mar 2020 00:53:05 +0000
Message-ID: <82417.c599291977@nixpkgs.nixlore.dev>
In-Reply-To: <82417@nixpkgs.nixlore.dev>
References: <82417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82417#issuecomment-599291977
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to block the download of the standalone cli but extension is still broken.

Right now the recommended fix editing the config file of Wakatime to set `standalone = false`.
