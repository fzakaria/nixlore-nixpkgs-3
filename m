From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Sun, 03 Mar 2019 14:10:30 +0000
Message-ID: <18355.c469026655@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-469026655
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 alright. I wonder if there are drawbacks of using `deployment.container.*` option *inside* container config versus `containers.*` *outside* container config (apart from implementation complications).
