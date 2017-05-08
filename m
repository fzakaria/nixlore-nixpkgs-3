From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:45:01 +0000
Message-ID: <25620.c299970482@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299970482
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 in this case its likely best to use `wrapProgram` and `set PYTHONPATH`, not `--prefix PYTHONPATH`. You could also consider using `wrapPythonPrograms`.
