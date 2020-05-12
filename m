From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Tue, 12 May 2020 15:58:54 +0000
Message-ID: <87219.c627435152@nixpkgs.nixlore.dev>
In-Reply-To: <87219@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#issuecomment-627435152
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it can break, as options coming later in the file override the ones before them, so setting `log_line_prefix` in `extraConfig` will just override this. I think this is the standard behaviour for NixOS modules.
