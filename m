From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing dependencies from python package
Date: Thu, 29 Oct 2015 15:48:50 +0000
Message-ID: <10693.c152221745@nixpkgs.nixlore.dev>
In-Reply-To: <10693@nixpkgs.nixlore.dev>
References: <10693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10693#issuecomment-152221745
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use:

```
$ nix-shell -p pythonPackages.flask
$ python -c "import flask"
```

See http://nixos.org/nixpkgs/manual/#sec-python for more details
