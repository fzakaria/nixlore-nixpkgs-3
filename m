From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Thu, 24 Mar 2016 18:40:23 +0000
Message-ID: <13941.c200964068@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-200964068
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I think you're right, `gcc -Q --help=target | grep march` shows x86-64 on my system.
