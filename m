From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse-sdk-47 download is failing in the stable 18.03 channel
Date: Sat, 15 Dec 2018 18:07:30 +0000
Message-ID: <44262.c447586955@nixpkgs.nixlore.dev>
In-Reply-To: <44262@nixpkgs.nixlore.dev>
References: <44262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44262#issuecomment-447586955
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay. Your analysis is correct, 18.03 had an old version of 4.7, which apparently had been removed upstream.

The current stable version 18.09 should have a more recent version with working downloads.

If you find any other issues with the Eclipse packaging then feel free to add a `@rycee` tag and I'll take a look.
