From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Sun, 12 Apr 2020 17:24:42 +0000
Message-ID: <83080.c612649014@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-612649014
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on refactoring last days. Trying to seperate the primary imports. I think it seems clear to me that patching mx.py isn't a good long term solution. mx is a build tool that goes against nix in so many ways. There needs to be developed a nix specific mx build tool imo.
