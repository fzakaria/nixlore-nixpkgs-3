From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox 65
Date: Tue, 29 Jan 2019 23:27:09 +0000
Message-ID: <54504.c458748794@nixpkgs.nixlore.dev>
In-Reply-To: <54504@nixpkgs.nixlore.dev>
References: <54504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54504#issuecomment-458748794
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is actually what motivated me to start the discussion initially (in #nixos-borg). [#nixos-borg logs](https://logs.nix.samueldr.com/nixos-borg/2019-01-29#1548800467-1548803881;), [#nixos-dev logs](https://logs.nix.samueldr.com/nixos-dev/2019-01-29#1548802048-1548804038;)

@LnL7 counted ~25k packages for x86_64-linux. I think as a general rule, above 5k packages should go to staging. By this logic (this PR has 2.5k x64_64-linux rebuilds), and because we'd like to have Firefox as fast as possible, I think this can go to master.
