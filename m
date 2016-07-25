From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Mon, 25 Jul 2016 04:57:05 +0000
Message-ID: <17237.c234839827@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-234839827
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, that was indeed the issue. Maybe an easier fix is to just give a clear error when both `source` and `text` are specified?
