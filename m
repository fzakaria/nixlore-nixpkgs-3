From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drone-server: init
Date: Wed, 23 Mar 2022 10:26:42 +0000
Message-ID: <73971.c1076202001@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971#issuecomment-1076202001
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: Drone is not fully open source anymore. There is a community fork of the last open version. https://woodpecker-ci.org/ We use it at https://codeberg.org/ and it works well. So i suggest to package that instead.

I looked into it, but it seems to only support container-based runners. I'm using the exec runner and the ssh runner in droneCI extensively. Not sure what other features are missing in woodpecker. Drone still is fully open source, the licence just prohibits using certain parts for enterprise if I'm not mistaken.
