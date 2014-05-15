From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Thu, 15 May 2014 08:17:13 +0000
Message-ID: <2146.c43180596@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-43180596
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, `patchShebangs` detects additional arguments to `env` and fails with an error message in that case.
