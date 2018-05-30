From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Wed, 30 May 2018 19:20:41 +0000
Message-ID: <40835.c393285438@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-393285438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages like kicad and notmuch are currently rather awkward in that they are C/C++ programs, but 
provide Python bindings.

- `kicad`: I couldn't find any docs explaining how the Python bindings are supposed to be build
- `notmuch`: these are available as `python.pkgs.notmuch`
