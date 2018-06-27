From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 27 Jun 2018 12:21:51 +0000
Message-ID: <38991.c400652281@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400652281
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should revert the change for now, given the pain this is causing non-NixOS deployments.

That feels like a slight over-reaction considering how trivial the fix is. It's just a matter of setting two environment variables -- possibly even only one -- and then everything works fine.
