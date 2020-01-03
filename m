From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Fri, 03 Jan 2020 02:18:44 +0000
Message-ID: <76831.c570436914@nixpkgs.nixlore.dev>
In-Reply-To: <76831@nixpkgs.nixlore.dev>
References: <76831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76831#issuecomment-570436914
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbrgm I managed to build it with custom `preBuild` phase on top of @filalex77's PR https://github.com/marsam/nixpkgs/blob/e6710f5c272a10894d73643a82acd634807dea75/pkgs/tools/misc/docker-slim/default.nix. 
Do you mind integrating my changes or do you prefer it if I add them to @filalex77's PR?
