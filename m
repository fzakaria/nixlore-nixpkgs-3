From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Fri, 10 Nov 2017 12:18:36 +0000
Message-ID: <30882.c343459276@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-343459276
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Thanks for your thoughts. I would go one step further to propose a subsection in the docs with the above patterns with a title like **"Possible pittfalls of cross-compilation in nixpkgs"**. Of course the `doCheck` stuff is the easy from all, but maintainers should know what we expect from their packages to be cross-compilation friendly. We have equal like patterns in other envs like darwin, where we make stuff like `systemd` optional build inputs, so that anything builds on linux as well as on darwin.
