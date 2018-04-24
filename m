From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jira: init at 1.0.17
Date: Tue, 24 Apr 2018 14:01:13 +0000
Message-ID: <39363.c383942123@nixpkgs.nixlore.dev>
In-Reply-To: <39363@nixpkgs.nixlore.dev>
References: <39363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39363#issuecomment-383942123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39363&attempt_id=870683c5-f550-4220-bc30-8a7d950706ea)

Attempted: go-jira

Partial log (click to expand)
```
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/140basic-attach.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/200scrum.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/300kanban.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/400project.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/500process.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/t/600task.t: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17/share/go/src/gopkg.in/Netflix-Skunkworks/go-jira.v1/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/s9k078n256vg5i6427s0bgqc530s6f4f-go-jira-1.0.17...
/nix/store/93lk5ls7wjfvjcc6c2smd93abn8b6wfb-go-jira-1.0.17-bin
```
