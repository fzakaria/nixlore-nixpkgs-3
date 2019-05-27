From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document wrapGAppsHook
Date: Mon, 27 May 2019 23:03:45 +0000
Message-ID: <16285.c496318009@nixpkgs.nixlore.dev>
In-Reply-To: <16285@nixpkgs.nixlore.dev>
References: <16285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-496318009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst It should go to `nativeBuildInputs`, though. But be wary of https://github.com/NixOS/nixpkgs/issues/56943
