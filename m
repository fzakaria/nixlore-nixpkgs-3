From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Sat, 21 Nov 2026 08:25:32 +0000
Message-ID: <566279.c7059901243@nixpkgs.nixlore.dev>
In-Reply-To: <566279@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#issuecomment-7059901243
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121082532.Kke6lH9V6ez1E5QtEe6Qj-YAJoKwxLFZY5mPzOn7AnQ@z>

Hi all,
I just rebased and updated the package and module to the latest version (1.4.5), along with a few fixes to the module.

I also split the built-in exercise media into `opengym.media` (`unfree`) so `opengym` and `opengym.frontend` stay strictly AGPL-3.0. I'm currently talking with the upstream author about how the media licensing might evolve, so for now keeping it opt-in as `unfree` is fine.

Thanks!
