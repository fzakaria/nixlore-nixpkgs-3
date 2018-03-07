From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Wed, 07 Mar 2018 22:48:18 +0000
Message-ID: <36453.c371313253@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-371313253
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The `statsd` test passes for me: https://gist.github.com/NeQuissimus/6243db2217a3c46fb28739e62ab502af#file-test_statsd-sh

- `systemd` test passes: https://gist.github.com/NeQuissimus/6243db2217a3c46fb28739e62ab502af#file-test_systemd-sh

- `vault` test does not pass, looking into it; fixed in #36458

- `openldap` test does not pass; fixed in #36459

- `fleet` should just be removed, it is a dead project

- `mesos` test passes locally: https://gist.github.com/NeQuissimus/6243db2217a3c46fb28739e62ab502af#file-test_mesos-sh

- `buildbot` builds fine for me but is non-deterministic: https://gist.github.com/NeQuissimus/6243db2217a3c46fb28739e62ab502af#file-build_buildbot-sh

- `samba` test fails because the `samba` build is broken, fixed in #36479
