From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Wed, 24 Jan 2018 19:22:55 +0000
Message-ID: <34207.c360244658@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#issuecomment-360244658
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 yeah it's not very cross-related IMO :).

Mostly saw the copybuf thing and figured I'd make sure we weren't getting unnecessarily poor performance in scenarios where the tools were used.

Not a huge priority either, even on musl--it still builds it just creates bad tools :).
