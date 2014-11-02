From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added some node packages
Date: Sun, 02 Nov 2014 20:59:12 +0000
Message-ID: <4734.c61423318@nixpkgs.nixlore.dev>
In-Reply-To: <4734@nixpkgs.nixlore.dev>
References: <4734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4734#issuecomment-61423318
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with: `for i in nib npm-check-updates node-stringprep ltx node-xmpp node-xmpp-core node-xmpp-client node-xmpp-component node-xmpp-server node-xmpp-serviceadmin node-xmpp-joap plc 7f jfs toobusy cordova sloc webpack;do nix-build -A nodePackages.$i;done`

Getting:

```
npm ERR! notsup Unsupported
npm ERR! notsup Not compatible with your operating system or architecture: fsevents@0.2.1
npm ERR! notsup Valid OS:    darwin
npm ERR! notsup Valid Arch:  any
npm ERR! notsup Actual OS:   linux
npm ERR! notsup Actual Arch: x64
```
