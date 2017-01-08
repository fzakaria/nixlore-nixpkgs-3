From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: corrected implementation of services.exim.config
Date: Sun, 08 Jan 2017 12:41:32 +0000
Message-ID: <21727.c271148635@nixpkgs.nixlore.dev>
In-Reply-To: <21727@nixpkgs.nixlore.dev>
References: <21727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21727#issuecomment-271148635
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redvers this is true though. We could make `extraConfig` standard for literal strings and `configFile` for paths.
