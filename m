From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow setting timezone via timedatectl
Date: Thu, 15 Jun 2017 19:45:31 +0000
Message-ID: <26608.c308846673@nixpkgs.nixlore.dev>
In-Reply-To: <26608@nixpkgs.nixlore.dev>
References: <26608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26608#issuecomment-308846673
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/26608/files#diff-de67a90fdc8239d085560b0393b3daf4R31 defaults to UTC, so this would not change behaviour from existing installations besides allowing imperative changes to the timezone. I'll add it to the option description.
