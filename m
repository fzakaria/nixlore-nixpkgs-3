From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teewords: 0.7.3.1 -> 0.7.4
Date: Thu, 16 Jan 2020 14:52:22 +0000
Message-ID: <77794.c575187048@nixpkgs.nixlore.dev>
In-Reply-To: <77794@nixpkgs.nixlore.dev>
References: <77794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77794#issuecomment-575187048
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar change I forgot to upstream. While you are at it, maybe you could run the missing hooks in build and configure phases: `runHook preBuild` / `runHook postBuild`.
