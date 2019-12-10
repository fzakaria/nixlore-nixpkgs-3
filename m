From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: docker: build failure on Darwin
Date: Tue, 10 Dec 2019 05:18:12 +0000
Message-ID: <75355.c563831445@nixpkgs.nixlore.dev>
In-Reply-To: <75355@nixpkgs.nixlore.dev>
References: <75355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75355#issuecomment-563831445
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could backport https://github.com/NixOS/nixpkgs/pull/72002/; however I recommend you to upgrade to 19.09, because 19.03 has reached end of support:
>End of support is planned for end of October 2019, handing over to 19.09.
https://nixos.org/nixos/manual/release-notes.html#sec-release-19.03-highlights
