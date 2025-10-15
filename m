From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vixie cron email not accepted by gmail
Date: Wed, 15 Oct 2025 01:43:43 +0000
Message-ID: <70562.c3404210122@nixpkgs.nixlore.dev>
In-Reply-To: <70562@nixpkgs.nixlore.dev>
References: <70562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70562#issuecomment-3404210122
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the real solution here is to enhance the `cron` module to work with `cronie` as well, which has the requested features... this way we don't need to maintain custom patches for arbitrary features some of our users want to see

@AndersonTorres do you have any capacity to comment on running `cronie` on nixos?
