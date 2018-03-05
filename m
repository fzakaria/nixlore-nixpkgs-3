From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build initrd (on latest unstable)
Date: Mon, 05 Mar 2018 10:11:52 +0000
Message-ID: <36330.c370371379@nixpkgs.nixlore.dev>
In-Reply-To: <36330@nixpkgs.nixlore.dev>
References: <36330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36330#issuecomment-370371379
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing `line 1: .attrs.sh: No such file or directory` results from a change made in 0d0021588015 by @edolstra - pinging because of that. @vcunat and @shlevy are authors of the file as well.
