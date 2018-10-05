From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Fri, 05 Oct 2018 07:06:36 +0000
Message-ID: <47883.c427267099@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-427267099
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
collecting systemd units exection time
+ master: running command: systemd-analyze blame
master: 4min 58.696s kubelet-bootstrap.service
master: 6.169s docker.service
```
Hmm, it seems I have to work on the image sizes I load at `kubelet` start:/
