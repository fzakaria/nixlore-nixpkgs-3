From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Mon, 19 Feb 2018 16:12:13 +0000
Message-ID: <35166.c366738153@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-366738153
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash Wow, google really failed me — thanks for saving me a lot of effort!

@dezgeg I think that’s mostly what I’d need, but it lacks full HDMI support. Without HDMI, I wouldn’t have been able to debug the UART/serial issue on the RPi (systemd wasn’t automatically starting getty on ttyS1), so I’d like to ensure I/we have the option of supporting HDMI for those kinds of scenarios.
