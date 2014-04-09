From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make openssl deterministic.
Date: Wed, 09 Apr 2014 16:30:08 +0000
Message-ID: <2182.c39985396@nixpkgs.nixlore.dev>
In-Reply-To: <2182@nixpkgs.nixlore.dev>
References: <2182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2182#issuecomment-39985396
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a pretty bad entropy source :-) Certainly not a secure one because it would be the same for all users of the same binary.
