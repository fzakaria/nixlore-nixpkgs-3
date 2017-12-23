From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backport terraform improvements to 17.09
Date: Sat, 23 Dec 2017 11:03:08 +0000
Message-ID: <33003.r85421470@nixpkgs.nixlore.dev>
In-Reply-To: <33003@nixpkgs.nixlore.dev>
References: <33003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33003#pullrequestreview-85421470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/docker-release/push.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/changelog-links.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/debug-terraform: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0/share/go/src/github.com/hashicorp/terraform/scripts/build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-terraform-0.11.0.drv-0 in /nix/store/j2mw1jds00ainivcdvji7q7d953g616p-terraform-0.11.0...
/nix/store/84zrfhswcba4kmqkk4x7g3h7l69sikis-terraform-0.10.8-bin
/nix/store/9zy782azi4v8szjwiir85gv4ngrv4ykr-terraform-0.11.0-bin
```
