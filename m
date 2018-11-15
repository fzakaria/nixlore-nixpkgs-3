From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 19:58:50 +0000
Message-ID: <50425.c439170548@nixpkgs.nixlore.dev>
In-Reply-To: <50425@nixpkgs.nixlore.dev>
References: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425#issuecomment-439170548
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ pwd
/nix/store/ray769rvcz08xwvn8nk1csapg1660m6p-browserpass-2.0.18-bin/etc

$ cat chrome-host.json
{
  "name": "com.dannyvankooten.browserpass",
  "description": "Browserpass binary for the Chrome extension",
  "path": "/nix/store/ray769rvcz08xwvn8nk1csapg1660m6p-browserpass-2.0.18-bin/bin/browserpass",
  "type": "stdio",
  "allowed_origins": [
    "chrome-extension://naepdomgkenhinolocfifgehidddafch/",
    "chrome-extension://klfoddkbhleoaabpmiigbmpbjfljimgb/"
  ]
}
```

browserpass id in chrome extension: ID: naepdomgkenhinolocfifgehidddafch
