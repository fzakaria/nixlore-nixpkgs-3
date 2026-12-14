From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Mon, 14 Dec 2026 19:40:34 +0000
Message-ID: <463831.c7711580580@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-7711580580
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure but wasn't this resolved in https://github.com/NixOS/nixpkgs/pull/563053?

e.g. `godot-mono.override { useDotnetFromEnv = true; }` with `dotnet-sdk_9` in the environment
