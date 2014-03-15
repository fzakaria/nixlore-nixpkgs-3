From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 12:46:55 +0000
Message-ID: <1957.c37724870@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37724870
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way of handling is to have an attrset for common things, and then always override that one in each case. I had committed some variants of that.
