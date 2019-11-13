From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Wed, 13 Nov 2019 13:04:50 +0000
Message-ID: <73087.c553395479@nixpkgs.nixlore.dev>
In-Reply-To: <73087@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#issuecomment-553395479
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working in this, and sorry for the delay
>I also started working on a tool to try to support partial builds. It's not complete yet, but it could be helpful in the future.

I would also like to work on this in the future, right now `node-packages/node-packages-vXX.nix` only lists the packages without version, I was thinking that we could keep a package.json and package-lock.json in nixpkgs to track only the related updates
