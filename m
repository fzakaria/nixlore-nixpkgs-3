From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau loaded with nvidia
Date: Thu, 04 Oct 2018 00:46:20 +0000
Message-ID: <29514.c426849230@nixpkgs.nixlore.dev>
In-Reply-To: <29514@nixpkgs.nixlore.dev>
References: <29514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29514#issuecomment-426849230
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) @moaxcp , did you try bumblebee as mentioned by @vcunat ? It's indeed the solution I had found for optimus drivers last time I checked (a couple years ago): run everything on the integrated graphics card by default, and have the `optirun` command provided by bumblebee to run things on the discrete card.
