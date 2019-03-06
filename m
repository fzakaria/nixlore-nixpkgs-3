From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Wed, 06 Mar 2019 22:26:48 +0000
Message-ID: <56973.c470302439@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#issuecomment-470302439
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I think we might replace the LD_LIBRARY_PATH dance by adding 'autoPatchelfHook' to the build inputs and 'libva' to 'runtimeDependencies'
I will try it out once I have access to a faster building rig. Waiting for 2 hours ain't fun.
Is there any way to keep the build artifacts and enjoy incremental compilation ?
