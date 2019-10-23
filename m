From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 14:54:28 +0000
Message-ID: <71291.c545483447@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-545483447
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur You've removed the override for `certifi` but that's AFAIK needed for `simp_le` to verify the ACME endpoint. That should be the issue you're experiencing.
