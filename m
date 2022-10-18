From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd installation of docker is incomplete.
Date: Tue, 18 Oct 2022 18:15:03 +0000
Message-ID: <70407.c1282818980@nixpkgs.nixlore.dev>
In-Reply-To: <70407@nixpkgs.nixlore.dev>
References: <70407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70407#issuecomment-1282818980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Manually copying the file to `/etc/systemd/system/docker.socket` uncovers another error, however. The `ExecStart` path of `docker.service` was never patched.

Did you try systemctl symlink on the file?

Running services of packages is out of scope on distros other than NixOS currently and this problem exists with most other services, too.
