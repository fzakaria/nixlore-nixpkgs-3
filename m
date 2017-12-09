From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace: Opening a file dialog crashes Solvespace on KDE Plasma
Date: Sat, 09 Dec 2017 16:31:21 +0000
Message-ID: <32393.c350485938@nixpkgs.nixlore.dev>
In-Reply-To: <32393@nixpkgs.nixlore.dev>
References: <32393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32393#issuecomment-350485938
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `wrapGAppsHook` is missing in the derivation.
