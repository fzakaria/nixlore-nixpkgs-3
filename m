From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 11:19:32 +0000
Message-ID: <48749.c431660407@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431660407
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, doesn't seem like changes in the PR help, the error changed to `machine.slice`, but the behavior is the same:
```
Failed to attach to cgroup /machine.slice/container@test.service: Device or resource busy
```
