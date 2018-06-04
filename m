From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "curl: 7.59.0 -> 7.60.0"
Date: Mon, 04 Jun 2018 12:44:20 +0000
Message-ID: <41442.c394341497@nixpkgs.nixlore.dev>
In-Reply-To: <41442@nixpkgs.nixlore.dev>
References: <41442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41442#issuecomment-394341497
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can avoid the mass rebuild by introducing `curl_7_59` and using it for Nix. Have you tested that the downgrade helps?
