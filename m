From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiiudownloader{,-unwrapped}: init at 3.3
Date: Sun, 20 Dec 2026 21:27:45 +0000
Message-ID: <605149.c7894888424@nixpkgs.nixlore.dev>
In-Reply-To: <605149@nixpkgs.nixlore.dev>
References: <605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605149#issuecomment-7894888424
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it turns out wiiudownloader doesn't have any flag that displays its version, I removed `versionCheckHook`, should be fine now (no idea why it worked locally before)
