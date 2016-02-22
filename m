From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Mon, 22 Feb 2016 19:48:55 +0000
Message-ID: <13059.c187349201@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-187349201
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility is to do your original proposal, and simply document the changed semantics in the release notes. For instance, in the example I posted, the fix is pretty easy (just remove the `NAME==...` check).
