From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel with rules_typescript does not work
Date: Tue, 24 Jul 2018 21:18:23 +0000
Message-ID: <43955.c407555475@nixpkgs.nixlore.dev>
In-Reply-To: <43955@nixpkgs.nixlore.dev>
References: <43955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43955#issuecomment-407555475
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could patch the runfiles.bash file. It's arguably the correct thing to hardcode absolute paths in that file (or equivalently, hardcode `PATH` in that script).

@Profpatsch could you file a followup ticket about this and assign it to yourself?
