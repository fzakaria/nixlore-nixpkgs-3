From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add ecdsa-sha2-nistp384 host key
Date: Thu, 17 Dec 2026 18:56:28 +0000
Message-ID: <598101.c7817214026@nixpkgs.nixlore.dev>
In-Reply-To: <598101@nixpkgs.nixlore.dev>
References: <598101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598101#issuecomment-7817214026
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 NIST P-384 does not meet the SafeCurves requirements: https://safecurves.cr.yp.to/. That's the curve this PR tries to add, right? If this is the case, do we really want continue with this change?
