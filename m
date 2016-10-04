From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arduino: 1.6.9 -> 1.6.12
Date: Tue, 04 Oct 2016 07:25:13 +0000
Message-ID: <19211.c251313688@nixpkgs.nixlore.dev>
In-Reply-To: <19211@nixpkgs.nixlore.dev>
References: <19211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19211#issuecomment-251313688
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cko. Could you also remove all mentions of package/library indexes from both `default.nix` and `downloads.nix`? After https://github.com/arduino/Arduino/issues/5143 they are no longer needed.
