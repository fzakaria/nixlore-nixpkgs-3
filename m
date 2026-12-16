From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camera-streamer: fix libcamera-related build failure
Date: Wed, 16 Dec 2026 19:04:30 +0000
Message-ID: <602939.c7782365733@nixpkgs.nixlore.dev>
In-Reply-To: <602939@nixpkgs.nixlore.dev>
References: <602939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602939#issuecomment-7782365733
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch looks good to me, the `finalAttrs` stuff improves quality of life when overriding I'm guessing?

gets rid of any scoping issues that `rec` has
