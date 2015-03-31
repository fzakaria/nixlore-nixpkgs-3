From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-Alien-wxWidgets fails check phase
Date: Tue, 31 Mar 2015 19:59:56 +0000
Message-ID: <7099.c88227897@nixpkgs.nixlore.dev>
In-Reply-To: <7099@nixpkgs.nixlore.dev>
References: <7099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7099#issuecomment-88227897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing, perl-Alien-wxWidgets tests succeed for me on x86_64-linux. Could it be that you've run it as a non-chrooted build? (Or maybe it's just non-determinitsic.)
