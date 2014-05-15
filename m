From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Thu, 15 May 2014 17:35:50 +0000
Message-ID: <2146.c43240756@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-43240756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I read it, the issue has nothing to do with additional arguments to env. It's concerned with the fact that scripts cannot be used as an interpreter of other scripts on BSD.

That limitation shouldn't exist, btw, when those scripts are interpreted by bash.
