From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidEnv.platformTools: add /bin
Date: Sun, 26 Apr 2015 10:13:57 +0000
Message-ID: <7515.c96360107@nixpkgs.nixlore.dev>
In-Reply-To: <7515@nixpkgs.nixlore.dev>
References: <7515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7515#issuecomment-96360107
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can add another derivation with symlinks. I'd propose then to rename existing `platformTools` as `platformToolsOrig` (I don't think it is used outside of `androidSDK`, so should be harmless), and name this new derivation as `platformTools` for users' convenience.
