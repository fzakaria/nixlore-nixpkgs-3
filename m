From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Tue, 12 Mar 2024 23:24:35 +0000
Message-ID: <3192.c1992732244@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-1992732244
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It indeed seems to satisfy the requirements. We could leave this open as a tracking issue for defaulting to 
`system.etc.overlay.enable = true`, `system.etc.overlay.mutable = false`, or just close it and let people file new bugs.
