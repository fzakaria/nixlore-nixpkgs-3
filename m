From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Fri, 23 Aug 2019 08:44:13 +0000
Message-ID: <49415.c524229781@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-524229781
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with timers giving a conflicting job queue on the systemd-side of things every once in a while.  We opened an upstream issue for this. https://github.com/systemd/systemd/issues/10626

I'm not sure if there's anything for us to fix here on the NixOS side of things. I'd be OK with closing.
