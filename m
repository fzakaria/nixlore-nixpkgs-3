From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Tue, 27 Jun 2017 19:04:54 +0000
Message-ID: <26632.c311454574@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-311454574
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to mention this so late, but it just occurred to me that you *could* create the runtime dir with the appropriate ownership via `preStart` if you preferred to use the builtin privsep thing.
