From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 23 May 2025 07:27:35 +0000
Message-ID: <66346.c2903528384@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-2903528384
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> types.separatedString " " if its an option representing command line arguments (ideally it should be listOf str for new modules)

Can you explain why `listOf str` should be used?

Should it be manually merged with `" "` in the `config = {}` section? Should we use `apply` in mkOptions?
Why is seperatedString even bad in the first place?
