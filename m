From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 19:41:29 +0000
Message-ID: <79864.c587725527@nixpkgs.nixlore.dev>
In-Reply-To: <79864@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-587725527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Upstream confirms my findings - that octave 5.x is compatible with sundials 2.x only: https://savannah.gnu.org/bugs/?57854#comment1 :

> I'm closing this as a bug report, since everything that is intended to work is working as far as I know, Octave verion 5 builds and works with SUNDIALS version 2.x, and Octave version 6 builds and works with SUNDIALS version 3.x (partially) and 4.x (fully). 

We'll wait for octave 6 and see what's up with sundials 5.x then.
