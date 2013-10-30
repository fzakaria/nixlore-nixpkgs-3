From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit and other should raise and error if no sha256 or similar was specified
Date: Wed, 30 Oct 2013 12:56:49 +0000
Message-ID: <1140.c27386389@nixpkgs.nixlore.dev>
In-Reply-To: <1140@nixpkgs.nixlore.dev>
References: <1140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1140#issuecomment-27386389
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting ... I'm pretty sure that using fetchgit without `sha256` used to work fine in the past, but apparently it doesn't anymore. I'm not sure I like that.

Anyway, I do agree that the error message fetchgit produces is very misleading and should be improved.
