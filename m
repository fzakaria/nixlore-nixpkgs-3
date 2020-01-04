From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.60 -> 1.5.70
Date: Sat, 04 Jan 2020 15:15:26 +0000
Message-ID: <76238.r338357436@nixpkgs.nixlore.dev>
In-Reply-To: <76238@nixpkgs.nixlore.dev>
References: <76238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76238#pullrequestreview-338357436
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is broken and will likely need to be fixed manually. Likely due to `* Update electron to 6.0.10 [Alexis Svinartchouk]` in the [changelog](https://github.com/balena-io/etcher/blob/master/CHANGELOG.md#2019-12-03).

```
The module '/tmp/.org.chromium.Chromium.waIvDU'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 73. This version of Node.js requires
NODE_MODULE_VERSION 64.
```
