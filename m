From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expand response files
Date: Sun, 30 Oct 2016 19:00:49 +0000
Message-ID: <19998.c257171055@nixpkgs.nixlore.dev>
In-Reply-To: <19998@nixpkgs.nixlore.dev>
References: <19998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19998#issuecomment-257171055
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

God I hate how messy this wrapper is. But yeah, for now this seems like the right approach.

To test it, I think the best bet is to just copy the whole cc-wrapper stuff to a new dir and write a new wrapCCWith thing using that copy, and use that to build a new stdenv to build some package or other.
