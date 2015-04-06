From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-Alien-wxWidgets fails check phase
Date: Mon, 06 Apr 2015 14:10:04 +0000
Message-ID: <7099.c90077245@nixpkgs.nixlore.dev>
In-Reply-To: <7099@nixpkgs.nixlore.dev>
References: <7099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7099#issuecomment-90077245
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl-Alien-wxWidgets and slic3r are now fixed in master and release-14.12 branches.

@Profpatsch: The error you pasted comes from the fact that newer perl removed the ModulePluggable module. So now it has to be an explicit dependency.
