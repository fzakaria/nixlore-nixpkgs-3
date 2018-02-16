From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 18:32:24 +0000
Message-ID: <35005.c366320143@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366320143
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linus Heckemann <notifications@github.com> writes:

> Can confirm that the issue persists with #35047 applied.

Can you describe the issue in more detail? Anything in the stderr/syslog/dmesg? Does it persist when you run `firefox` under `apulse`? (If it does, I'll try to package pressureaudio.)
