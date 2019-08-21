From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add unprivileged option
Date: Wed, 21 Aug 2019 19:47:16 +0000
Message-ID: <67130.c523620933@nixpkgs.nixlore.dev>
In-Reply-To: <67130@nixpkgs.nixlore.dev>
References: <67130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67130#issuecomment-523620933
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Good point! I guess it doesn't, at least by default:

```
# machinectl shell container /run/current-system/sw/bin/false
Connected to machine container. Press ^] three times within 1s to exit session.

Connection to machine container terminated.
# echo $?
0
```
