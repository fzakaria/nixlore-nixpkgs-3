From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {curl,libgit2}: build without libssh2 by default
Date: Sat, 02 Jan 2027 10:10:15 +0000
Message-ID: <609755.c8304456114@nixpkgs.nixlore.dev>
In-Reply-To: <609755@nixpkgs.nixlore.dev>
References: <609755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609755#issuecomment-8304456114
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on matrix there were concerns about increasing the rebuild count on `openssh`, but i don't see the issue as `openssh` already needs to go to staging.
