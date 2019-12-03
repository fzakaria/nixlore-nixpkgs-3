From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Tue, 03 Dec 2019 10:36:50 +0000
Message-ID: <74379.c561107277@nixpkgs.nixlore.dev>
In-Reply-To: <74379@nixpkgs.nixlore.dev>
References: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379#issuecomment-561107277
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but if we do that, it can't be updated from nix, because how do you diff state changed by gitlab-runner from intended config changes done via nix?
