From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardening: Lynis recommendations
Date: Tue, 25 Jun 2019 19:33:08 +0000
Message-ID: <63768.c505590162@nixpkgs.nixlore.dev>
In-Reply-To: <63768@nixpkgs.nixlore.dev>
References: <63768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63768#issuecomment-505590162
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kernel.sysrq` should not be enabled by default (only in a developer profile).
