From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker: fails because no /var/run/docker.sock
Date: Sun, 08 Mar 2015 10:14:47 +0000
Message-ID: <6616.c77742029@nixpkgs.nixlore.dev>
In-Reply-To: <6616@nixpkgs.nixlore.dev>
References: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616#issuecomment-77742029
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting the container with `sudo` works.

---

Started:

``` bash
$ docker run -it \
    --name lynx \
    jess/lynx
```

successfully, but I guess I shouldn't do this with root, should I?
