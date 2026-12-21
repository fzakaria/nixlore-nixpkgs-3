From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run borgmatic.service under user privileges
Date: Mon, 21 Dec 2026 17:27:43 +0000
Message-ID: <343454.c7920699008@nixpkgs.nixlore.dev>
In-Reply-To: <343454@nixpkgs.nixlore.dev>
References: <343454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343454#issuecomment-7920699008
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmitry-boreysha Is this still an issue?

If yes, can you then share the hardening configuration of the borgmatic service `systemctl cat --user borgmatic.service`? 
This seems like a problem where `SystemCallFilter` forbids some syscall.
