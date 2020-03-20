From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 80.0.3987.132 -> 80.0.3987.149
Date: Fri, 20 Mar 2020 04:07:31 +0000
Message-ID: <82874.c601516239@nixpkgs.nixlore.dev>
In-Reply-To: <82874@nixpkgs.nixlore.dev>
References: <82874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82874#issuecomment-601516239
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on Aarch64 with a quick test of `chromium` including youtube. (Better late than never!)

`chromiumDev` failed to build due to the following, which looks related to 02ca096a85eced0d653004ae95f7cc6d8597b13e:

```
ln: failed to create symbolic link 'buildtools/linux64/clang-format': File exists
```
