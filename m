From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.CF: workaround intermittent CFRuntime.c failures
Date: Mon, 18 Nov 2019 10:23:40 +0000
Message-ID: <73572.r318227513@nixpkgs.nixlore.dev>
In-Reply-To: <73572@nixpkgs.nixlore.dev>
References: <73572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73572#pullrequestreview-318227513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, let's do this hack for now; re-running ninja should be a very low overhead compared to restarting all the jobs on Hydra.  Perhaps we can follow-up soon with llvm update.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
