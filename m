From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python wrapper generator now fixes the argv[0] for console_scripts.
Date: Sun, 27 Jul 2014 12:05:52 +0000
Message-ID: <3387.c50262698@nixpkgs.nixlore.dev>
In-Reply-To: <3387@nixpkgs.nixlore.dev>
References: <3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3387#issuecomment-50262698
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead I propose the use of `exec -a originalName` in makeWrapper itself. That would change the argv[0] of any program, not only python.
