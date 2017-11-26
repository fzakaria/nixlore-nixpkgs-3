From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: ipfs check not working
Date: Sun, 26 Nov 2017 07:44:49 +0000
Message-ID: <32059.c346990591@nixpkgs.nixlore.dev>
In-Reply-To: <32059@nixpkgs.nixlore.dev>
References: <32059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32059#issuecomment-346990591
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is the issue here. It has to be added to the package definition.

```
2017-06-18 02:40:03: netdata: INFO: PLUGINSD: '/nix/store/y34mf0d68wgx3h1wm1igc510np7w0qc0-netdata-1.5.0/libexec/netdata/plugins.d/node.d.plugin' thread exiting
/nix/store/y34mf0d68wgx3h1wm1igc510np7w0qc0-netdata-1.5.0/libexec/netdata/plugins.d/python.d.plugin: line 2: exec: ERROR python IS NOT AVAILABLE IN THIS SYSTEM: not found
```
