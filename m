From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Tue, 24 Jun 2014 09:13:08 +0000
Message-ID: <2963.c46948724@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46948724
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'd think `extraFlags` is better. Otherwise we just create a maintenance problem (we'll forever be chasing the flags provided by updatedb).
