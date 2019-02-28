From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Thu, 28 Feb 2019 15:52:47 +0000
Message-ID: <55973.c468325104@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-468325104
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko if I wanted to edit the bwrap options for my own uses, how should I implement this to make that possible? Maybe I should include it as an arg in the derivation and use `overrideAttrs`? Or maybe I should just make my own custom `FHSUserEnv`, but I want to re-use as much upstream code as I can.
