From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage sometimes fails to build the image
Date: Tue, 23 Jan 2018 18:02:31 +0000
Message-ID: <34137.c359877292@nixpkgs.nixlore.dev>
In-Reply-To: <34137@nixpkgs.nixlore.dev>
References: <34137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34137#issuecomment-359877292
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve experienced this problem as well. We build quite a lot of docker images using the nixpkgs `dockerTools.buildImage` which is triggered by our Jenkins, but it happens only sometimes, most of the time the builds succeed.
