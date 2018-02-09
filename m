From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: firefox: enable pulseaudio by default in wrapper
Date: Fri, 09 Feb 2018 19:22:13 +0000
Message-ID: <24012.c364534264@nixpkgs.nixlore.dev>
In-Reply-To: <24012@nixpkgs.nixlore.dev>
References: <24012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24012#issuecomment-364534264
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue was discussed before. See #29250.

My view is still the same: PulseAudio is insecure and horribly broken by design, NixOS shouldn't push it onto users.
It should be strictly opt-in, not opt-out.
