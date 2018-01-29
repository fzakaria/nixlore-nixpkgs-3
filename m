From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 8.0 -> 8.1, fix sandbox build
Date: Mon, 29 Jan 2018 14:41:54 +0000
Message-ID: <34291.c361265997@nixpkgs.nixlore.dev>
In-Reply-To: <34291@nixpkgs.nixlore.dev>
References: <34291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34291#issuecomment-361265997
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an issue (https://github.com/NixOS/nixpkgs/issues/34387) about it, hopefully somebody more knowledgable about the sandbox and texlive-combined can explain and maybe fix the issue. Its probably better to wait for that before I make a PR for a fix, since there may be more latex packages missing and I don't want to abuse hydra as a test machine.
