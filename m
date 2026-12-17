From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Thu, 17 Dec 2026 20:22:59 +0000
Message-ID: <588958.c7819717126@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958#issuecomment-7819717126
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PapayaJackal afaik, CVE-2026-120642 is not exploitable on its own, it would only affect scripts running under `-T` passing those values to operations that then enforce the taint check, without validating the values in the first place.

The CVSSv3 calculation and SSVC from CISA-ADP is likely wrong for that CVE.
