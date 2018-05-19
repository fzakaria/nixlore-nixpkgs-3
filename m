From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sat, 19 May 2018 09:56:13 +0000
Message-ID: <36266.c390393973@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-390393973
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I've written (https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370753857) above  some ideas on how to improve manual. Unfortunately, I don't have much time to actually sit down and write a PR.

@jcrben That `.overrideVersion` is something that sits in my head for a long time. I don't think it should go to `nixpkgs` - it's quite contra `nixpkgs` purposes. Also, it's implementation looks like to be complicated...
