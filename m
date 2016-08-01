From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE task switchers broken
Date: Mon, 01 Aug 2016 20:10:28 +0000
Message-ID: <17432.c236692698@nixpkgs.nixlore.dev>
In-Reply-To: <17432@nixpkgs.nixlore.dev>
References: <17432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17432#issuecomment-236692698
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my fault; I pushed a series of fixes for this and related problems shortly after the original commit, but since they weren't part of the same merge, the unstable channel updated without the bug fixes. It is fixed in master.
