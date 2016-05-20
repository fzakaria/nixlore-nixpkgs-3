From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Fri, 20 May 2016 11:13:17 +0000
Message-ID: <15571.c220579540@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-220579540
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra as the author of original https://github.com/NixOS/nixpkgs/commit/917ca8920da46b94867a01590423f66390a152c0. I suppose there were purity issues with it because applications could get SSL bundle from the host OS X or Linux system.
