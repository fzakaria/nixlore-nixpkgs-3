From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sickrage: init at v2018.07.21-1
Date: Mon, 10 Sep 2018 19:58:06 +0000
Message-ID: <46214.c420040206@nixpkgs.nixlore.dev>
In-Reply-To: <46214@nixpkgs.nixlore.dev>
References: <46214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46214#issuecomment-420040206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46214&attempt_id=08e780fe-300a-4591-bb46-46d49c18fb28)

Attempted: sickrage

Partial log (click to expand)
```
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/runscripts/init.freebsd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/runscripts/init.debian: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/runscripts/init.fedora: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1...
/nix/store/lib9qnw85f0lh7d5xxc1wqhhcp398rsa-sickrage-v2018.07.21-1
```
