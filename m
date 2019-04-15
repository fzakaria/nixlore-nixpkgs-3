From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Mon, 15 Apr 2019 10:56:38 +0000
Message-ID: <55848.c483205011@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-483205011
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MichaelXavier that bug shouldn't appear anymore on 19.03. Could you try this with the latest `release-19.03`  because I see the fix 8cb7ea7daebcef9c66e5bd4dda3ed7b18b178f03 was merged into that branch on Feb 19.
