From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: various commands broken by .py wrapping
Date: Fri, 24 Mar 2017 10:29:06 +0000
Message-ID: <24263.c288986602@nixpkgs.nixlore.dev>
In-Reply-To: <24263@nixpkgs.nixlore.dev>
References: <24263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24263#issuecomment-288986602
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes Python devs give modules a shebang and makes them executable. This way they can be executed, and still remain importable. When we add wrappers the files are no longer importable.
