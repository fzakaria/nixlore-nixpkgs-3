From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install any package: unexpected $undefined error
Date: Wed, 27 Jun 2018 15:15:49 +0000
Message-ID: <42642.c400711819@nixpkgs.nixlore.dev>
In-Reply-To: <42642@nixpkgs.nixlore.dev>
References: <42642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42642#issuecomment-400711819
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified the "one-liner" used to produce the above table to check if that version of nix could evaluate `citrix_receiver` -- looks like 16.09 and earlier produce the error you report.
