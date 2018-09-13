From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.6 -> 5.7.3, fix build
Date: Thu, 13 Sep 2018 00:09:49 +0000
Message-ID: <46589.c420839255@nixpkgs.nixlore.dev>
In-Reply-To: <46589@nixpkgs.nixlore.dev>
References: <46589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46589#issuecomment-420839255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46589&attempt_id=7e4e8107-c5fc-4056-8ba2-4c190b5e77c4)

Attempted: leo-editor

Partial log (click to expand)
```
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/plugins/leo_babel/examples/slowOut.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/plugins/leo_babel/tests/tests.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/plugins/leo_babel/babel_kill.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/scripts/leo: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/external/saveleo: interpreter directive changed from "/usr/bin/python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/extensions/hooks/commit-msg: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3/share/leo-editor/leo/extensions/hooks/pre-commit: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3...
postPatchMkspecs
/nix/store/sds7dhp4xn7lysbayv9mmj1ifahmvkkh-leo-editor-5.7.3
```
