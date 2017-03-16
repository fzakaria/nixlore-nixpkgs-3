From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Thu, 16 Mar 2017 08:34:20 +0000
Message-ID: <20484.c286990181@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-286990181
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer & @LnL7 i am using gnupg with scdaemon 2.1.19 and pinentry-mac-0.9.4 from nixpkgs/master. It works like a charm without `DYLD_FRAMEWORK_PATH`.
