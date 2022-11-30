From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Wed, 30 Nov 2022 19:34:28 +0000
Message-ID: <15930.c1332647164@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-1332647164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I would suspect that for most user facing scenarios, they would want the full version. In which case any closure savings would get thrown out the window.

Maybe just provide `ffmpeg` and `ffmpegMinimal` (for cases in which minimal closure is may be desirable) instead of a `ffmpegFull`.
