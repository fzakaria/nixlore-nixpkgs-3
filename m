From: "trusktr" <trusktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide builder or tool for Electron
Date: Wed, 22 Jan 2020 05:18:40 +0000
Message-ID: <46382.c577012195@nixpkgs.nixlore.dev>
In-Reply-To: <46382@nixpkgs.nixlore.dev>
References: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382#issuecomment-577012195
X-GitHub-Login: trusktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem, but for me it is about development of electron apps. I normally run

```
$ npm install
...
$ npm run build
...
$ ./node_modules/.bin/electron ./dist/main.js
```

in my projects, but this results in the `ENOENT` error as described in my [forum post](https://discourse.nixos.org/t/running-node-electron-app-gives-enoent-error-in-nixos/5590).

I wonder how to work on electron projects locally, where each one may have a different version of `electron` normally installed with `npm install` at the root of the project.
