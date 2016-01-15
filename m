From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam + Pulseaudio: Failed to connect to the context. Error: Connection refused
Date: Fri, 15 Jan 2016 14:45:15 +0000
Message-ID: <12406.c171978708@nixpkgs.nixlore.dev>
In-Reply-To: <12406@nixpkgs.nixlore.dev>
References: <12406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12406#issuecomment-171978708
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you removed my other patch which added `libstdc++` to `LD_PRELOAD`? Steam shouldn't have LD_PRELOAD errors in logs my itself, even with updated libstdc++.
