From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jira: init at 1.0.17
Date: Tue, 24 Apr 2018 13:51:36 +0000
Message-ID: <39363.c383938394@nixpkgs.nixlore.dev>
In-Reply-To: <39363@nixpkgs.nixlore.dev>
References: <39363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39363#issuecomment-383938394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39363&attempt_id=9c0ae167-d4e9-4294-b7dd-34bc54f3511f)

Attempted: go-jira

Partial log (click to expand)
```
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/200scrum.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/140basic-attach.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/400project.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/120custom-commands.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/000setup.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/100basic.t: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yn7b42inhdn68n4ds21423p5pnnnz55l-go-jira-1.0.17...
/nix/store/scfil8ydy0q3rz3qgss05gppjgy7ai18-go-jira-1.0.17-bin
```
