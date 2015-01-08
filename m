From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run patchShebangs function also in patchPhase
Date: Thu, 08 Jan 2015 10:07:00 +0000
Message-ID: <5368.c69159273@nixpkgs.nixlore.dev>
In-Reply-To: <5368@nixpkgs.nixlore.dev>
References: <5368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5368#issuecomment-69159273
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable preconfigure shebang patching for every derivation that has `allowedReferences`
