From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: 3.0.0 -> 3.0.1
Date: Wed, 04 Sep 2019 11:20:23 +0000
Message-ID: <67975.c527857797@nixpkgs.nixlore.dev>
In-Reply-To: <67975@nixpkgs.nixlore.dev>
References: <67975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67975#issuecomment-527857797
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails because of the NPM package chainpad-server-3.0.4 fails to be fetched. This is weird, because NPM has this package.

```
npm ERR! code E404
npm ERR! 404 Not Found - GET http://www.example.com/chainpad-server
npm ERR! 404
npm ERR! 404  'chainpad-server@3.0.4' is not in the npm registry.
npm ERR! 404 You should bug the author to publish it (or use the name yourself!)
npm ERR! 404 It was specified as a dependency of 'cryptpad'
npm ERR! 404
npm ERR! 404 Note that you can also install from a
npm ERR! 404 tarball, folder, http url, or git url.
```
