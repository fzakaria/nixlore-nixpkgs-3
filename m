From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPythonPrograms breaks python script
Date: Mon, 13 Apr 2015 22:02:29 +0000
Message-ID: <7366.c92513164@nixpkgs.nixlore.dev>
In-Reply-To: <7366@nixpkgs.nixlore.dev>
References: <7366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7366#issuecomment-92513164
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we're just thinking about this backwards. Instead of wrapping each python program, we could simply wrap the python interpreter, then put the wrapper in each python program's shebang. That way, the python programs don't need to be renamed.
