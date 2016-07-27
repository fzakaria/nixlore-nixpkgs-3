From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with seq package for Emacs 25 pre
Date: Wed, 27 Jul 2016 22:36:02 +0000
Message-ID: <17299.c235742877@nixpkgs.nixlore.dev>
In-Reply-To: <17299@nixpkgs.nixlore.dev>
References: <17299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17299#issuecomment-235742877
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is seq version 2.15 whereas Emacs comes with version 2.3.

This is a newer version, not an older version, right? That should be fine. We should remove `seq-1.11`, though.
