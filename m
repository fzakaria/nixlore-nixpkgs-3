From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Fri, 16 Jun 2017 00:05:08 +0000
Message-ID: <26275.c308897451@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-308897451
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I didn't realize at the time that the bootstrap compiler should be the previous version. We should probably change it to 1.16.0 then if it will fix this.

I'll look at the print-hashes.sh thing. It works for some things (like the beta channel), not sure why it fails there.
