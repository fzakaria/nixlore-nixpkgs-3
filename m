From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update FOSS EDA tools again
Date: Thu, 22 Aug 2019 06:53:58 +0000
Message-ID: <67022.c523774778@nixpkgs.nixlore.dev>
In-Reply-To: <67022@nixpkgs.nixlore.dev>
References: <67022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67022#issuecomment-523774778
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched over the icestorm conditional to the more specific `usePyPy ? stdenv.hostPlatform.system == "x86_64-linux"`, hopefully that should fix things :)
