From: "justinTM" <justinTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Tue, 07 Nov 2023 01:04:28 +0000
Message-ID: <47201.c1797108236@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-1797108236
X-GitHub-Login: justinTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ devbox add docker
Info: Package "docker@latest" already in devbox.json
✓ Computed the Devbox environment.
Info: Package "docker@latest" was already in devbox.json and was not modified
```

```console
$ docker build .
Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
```

hmm...
