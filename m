From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matomo: backport module fix (19.09)
Date: Mon, 18 Nov 2019 16:22:02 +0000
Message-ID: <73692.c555091734@nixpkgs.nixlore.dev>
In-Reply-To: <73692@nixpkgs.nixlore.dev>
References: <73692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73692#issuecomment-555091734
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. That's one less thing I have to do this week that I was planning (OK, hoping) to get done. I'm conflicted about dropping the beta. To be clear, not having the beta build is fine with me, it's the lack of 3.12 that I don't like. If we can backport 3.12 (which should be ready soon) to 19.09 I'd be happy; it did fix at least one rather annoying bug. (Personally, it doesn't affect me, as I run nixos-unstable, but most people will have a broken version)
