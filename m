From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cutegram
Date: Wed, 16 Dec 2015 14:44:24 +0000
Message-ID: <11684.c165129890@nixpkgs.nixlore.dev>
In-Reply-To: <11684@nixpkgs.nixlore.dev>
References: <11684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11684#issuecomment-165129890
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the evaluation error. Please check Travis in the future; I understand that Travis _build_ frequently fail for spurious reasons, but we need to keep it clear of evaluation errors.

@Profpatsch The version number in the derivation is still wrong. You cannot have the `v` prefix on there; please prepare another pull request to resolve this.
