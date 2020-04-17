From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft teams: while calling, teams fallbacks on ALSA plugin back-end which butchers the output
Date: Fri, 17 Apr 2020 17:17:20 +0000
Message-ID: <85449.c615365620@nixpkgs.nixlore.dev>
In-Reply-To: <85449@nixpkgs.nixlore.dev>
References: <85449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85449#issuecomment-615365620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside Pavucontrol, you see it uses an "ALSA Plugin" as a backend. It shows ALSA __only__ during a call, on the rest of the software it shows as a standard pulseaudio program output.
