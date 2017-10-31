From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-scrypt: init at 1.2
Date: Tue, 31 Oct 2017 18:26:49 +0000
Message-ID: <30930.c340857993@nixpkgs.nixlore.dev>
In-Reply-To: <30930@nixpkgs.nixlore.dev>
References: <30930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30930#issuecomment-340857993
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked around in `#lua` on freenode and it turns out that on OSX you need some extra compiler flags to get this to work, `-undefined dynamic_lookup`, I'll fix this up as soon as I can.
