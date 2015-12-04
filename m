From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Fri, 04 Dec 2015 15:58:46 +0000
Message-ID: <11434.c162004449@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-162004449
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel it should be the same, need for creating `/run/opengl-driver` manually, or setting another proper `LD_LIBRARY_PATH`.

The behavior should be the same as of now, except we don't need `LD_LIBRARY_PATH` which would apply to every binary.
