From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.toPath is misbehaving
Date: Wed, 29 Apr 2015 16:12:00 +0000
Message-ID: <7624.c97484097@nixpkgs.nixlore.dev>
In-Reply-To: <7624@nixpkgs.nixlore.dev>
References: <7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7624#issuecomment-97484097
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nobody knows what `toPath` was supposed to do (there is just a comment in the source about it being possibly obsolete). And it doesn't convert to a path but to a string...
