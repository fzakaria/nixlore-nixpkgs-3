From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Tue, 10 May 2022 23:09:29 +0000
Message-ID: <26722.c1122998144@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1122998144
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on commit https://github.com/NixOS/nixpkgs/commit/934e076a441e318897aa17540f6cf7caadc69028, added `boot.plymouth.enable = true` and Plymouth didn’t even come up at all. Do I need other settings now? Should I try an even fresher commit?
