From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 5.1.0 -> 5.2.0
Date: Sat, 08 Feb 2020 19:59:54 +0000
Message-ID: <79560.c583771337@nixpkgs.nixlore.dev>
In-Reply-To: <79560@nixpkgs.nixlore.dev>
References: <79560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79560#issuecomment-583771337
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5e7ad66e1f462f807c8736ff2842ddd6d8e1e37d/pkgs/development/interpreters/octave/default.nix#L80
```sh
$ curl http://octave.org
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
<html><head>
<title>301 Moved Permanently</title>
</head><body>
<h1>Moved Permanently</h1>
<p>The document has moved <a href="https://www.gnu.org/software/octave/">here</a>.</p>
</body></html>
```
So, please change to:
```
    homepage = "https://www.gnu.org/software/octave";
```
