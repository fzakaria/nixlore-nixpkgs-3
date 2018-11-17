From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: add missing system.extraDependencies
Date: Sat, 17 Nov 2018 13:15:50 +0000
Message-ID: <50392.c439616097@nixpkgs.nixlore.dev>
In-Reply-To: <50392@nixpkgs.nixlore.dev>
References: <50392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50392#issuecomment-439616097
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh indeed, trying it again my desktop config finishes in less than 15 seconds… weird. I guess something somewhere made my config take more than 1 minute to evaluate… maybe some non-pinned IFD somewhere that triggered a download at eval time that no longer occurs? I can't remember anything like this, but…

Anyway, sorry for the false flag and thank you for the fix!
