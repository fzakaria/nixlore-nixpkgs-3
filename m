From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transmission: add support for ports < 1024 (needs systemd >= 229)
Date: Sat, 26 Mar 2016 18:50:29 +0000
Message-ID: <14227.c201911286@nixpkgs.nixlore.dev>
In-Reply-To: <14227@nixpkgs.nixlore.dev>
References: <14227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14227#issuecomment-201911286
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. I think it would be better if you simply set the ambient capabilites in your configuration.nix. Adding it to the service module gives the impression that it's a supported/recommended mode of operation, which I certainly believe it should not be.

Anyway, I'm happy to defer to the module maintainers, so let's wait for their input.
