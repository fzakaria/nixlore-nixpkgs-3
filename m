From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional meta-information conventions
Date: Mon, 21 Jun 2021 15:25:11 +0000
Message-ID: <57833.c865124282@nixpkgs.nixlore.dev>
In-Reply-To: <57833@nixpkgs.nixlore.dev>
References: <57833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57833#issuecomment-865124282
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/120692 has mainProgram at least.

I think this should have been a list, with the first item being the "main" program, or otherwise some data structure that can have all the relevant runnables listed, with a special field for the main one.
