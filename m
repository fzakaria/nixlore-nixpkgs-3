From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Tue, 07 Apr 2015 20:29:05 +0000
Message-ID: <5583.c90722022@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-90722022
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks! I've been bisecting since yesterday, but it was going really slow. Had to backport some patches and rebuilding from source is sloooow. I'll test latest release-14.12 with your bumps before doing more bisecting.
