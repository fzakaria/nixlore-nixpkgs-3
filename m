From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC]: nixos/opendkim: umask, extraConfig options
Date: Mon, 10 Aug 2026 13:35:57 +0000
Message-ID: <78126.c5241029649@nixpkgs.nixlore.dev>
In-Reply-To: <78126@nixpkgs.nixlore.dev>
References: <78126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78126#issuecomment-5241029649
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks superseded by #333758, which added `services.opendkim.settings`. The original use case can now be handled with e.g. `services.opendkim.settings.UMask = "0002";`, so the dedicated "umask"/"extraConfig" changes here no longer seem necessary.
