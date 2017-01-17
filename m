From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono needs mprotect disabled when pax is enabled
Date: Tue, 17 Jan 2017 23:05:02 +0000
Message-ID: <21944.c273329648@nixpkgs.nixlore.dev>
In-Reply-To: <21944@nixpkgs.nixlore.dev>
References: <21944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21944#issuecomment-273329648
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahead of time compile may be what you want, if that avoids runtime codegen/execution.
