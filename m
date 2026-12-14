From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.makeScriptWriter: add runtimeInputs and inheritPath
Date: Mon, 14 Dec 2026 09:15:49 +0000
Message-ID: <600384.c7693481182@nixpkgs.nixlore.dev>
In-Reply-To: <600384@nixpkgs.nixlore.dev>
References: <600384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600384#issuecomment-7693481182
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if changing the generic `makeScriptWriter` is the way to go, I think there is a reason for the script / application split.
