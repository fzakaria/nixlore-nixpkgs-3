From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Wed, 24 May 2017 08:13:14 +0000
Message-ID: <26023.c303651358@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-303651358
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the same shell:

```
$ groups
users wheel tty audio video www-data networkmanager systemd-journal docker adbusers
$ docker-compose up --build
Building auth
ERROR: Couldn't connect to Docker daemon at http+docker://localunixsocket - is it running?

If it's at a non-standard location, specify the URL with the DOCKER_HOST environment variable.
$ docker ps
CONTAINER ID        IMAGE               COMMAND             CREATED             STATUS              PORTS               NAMES
```
