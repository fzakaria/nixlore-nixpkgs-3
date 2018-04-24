From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 19:31:13 +0000
Message-ID: <39400.c384052386@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-384052386
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I'm not sure it looked to me like a deterministic error. Could it be that the property in question does not exist if we ask _too fast_?
