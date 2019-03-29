From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump patchelf to 0.10
Date: Fri, 29 Mar 2019 17:18:19 +0000
Message-ID: <58518.c478080118@nixpkgs.nixlore.dev>
In-Reply-To: <58518@nixpkgs.nixlore.dev>
References: <58518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58518#issuecomment-478080118
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil see, this is what I was afraid of. ;)

1. I will propose for staging, sorry I forgot that this package is special.
2. How would I test with musl? I have no idea what it is (yet). But it seems to me that the patch you refer to is only for tests (that are disabled in this package because they still fail).
3. Tests still fail the same way (except that the number of failing tests is 25 now, not 24; I will update the counter in the comment). I can share output with you if interested.
