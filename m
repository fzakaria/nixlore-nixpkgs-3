From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: fix build on darwin
Date: Thu, 14 Nov 2019 16:53:04 +0000
Message-ID: <73391.c553977815@nixpkgs.nixlore.dev>
In-Reply-To: <73391@nixpkgs.nixlore.dev>
References: <73391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73391#issuecomment-553977815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures are not related to this PR
```
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.7-cherrypy-18.3.0.drv-0/CherryPy-18.3.0/cherrypy/test/test_wsgi_unix_socket.py", line 46, in <lambda>
    atexit.register(lambda: os.remove(self.path))
FileNotFoundError: [Errno 2] No such file or directory: '/private/tmp/nix-build-python3.7-cherrypy-18.3.0.drv-0/tmpulg2xnrxcp_test.sock'
```
