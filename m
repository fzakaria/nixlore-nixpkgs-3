From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Fri, 26 Apr 2019 06:51:22 +0000
Message-ID: <60217.c486947004@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-486947004
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I have tested building transifex locally, and changing this line: https://github.com/NixOS/nixpkgs/blob/7e2eb72407934c44cf72694772d346c684a35673/pkgs/tools/text/transifex-client/default.nix#L20 is enough to get it to work. I did set it to 4.0.0 locally.
