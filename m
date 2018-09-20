From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Thu, 20 Sep 2018 09:58:22 +0000
Message-ID: <46586.c423121413@nixpkgs.nixlore.dev>
In-Reply-To: <46586@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#issuecomment-423121413
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the warning now that 403 is returned, and changed the semantics of the `experimental` package function option to include stable builds.

@GrahamcOfBorg eval
