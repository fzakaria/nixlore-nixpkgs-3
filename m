From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-Alien-wxWidgets fails check phase
Date: Tue, 31 Mar 2015 21:05:07 +0000
Message-ID: <7099.c88246683@nixpkgs.nixlore.dev>
In-Reply-To: <7099@nixpkgs.nixlore.dev>
References: <7099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7099#issuecomment-88246683
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe updating slic3r will remove the need for perl-5.14 (which exists no more in nixpkgs master): https://github.com/alexrj/Slic3r/blob/master/.travis.yml (lists perl 5.20 as some of the environments).
