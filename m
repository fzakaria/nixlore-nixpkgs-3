From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Sat, 20 Jul 2019 01:50:53 +0000
Message-ID: <65000.c513425487@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-513425487
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an easy repro for the Rust case you're talking about? I've been testing alacritty recently and it's working fine.

(Happy to take the off-topic elsewhere. If there is an easy repro case, we should just file a bug to upstream Rust.)
