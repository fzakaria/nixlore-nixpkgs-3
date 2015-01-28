From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3b misses cdrkit dependency
Date: Wed, 28 Jan 2015 18:34:24 +0000
Message-ID: <6002.c71889110@nixpkgs.nixlore.dev>
In-Reply-To: <6002@nixpkgs.nixlore.dev>
References: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002#issuecomment-71889110
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, cdrecord doesn't _have_ to be setuid root. That's only necessary to get realtime scheduling. But that's probably not so important anymore.
