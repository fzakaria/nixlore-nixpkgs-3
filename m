From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver: check that selected layout exists
Date: Tue, 21 Mar 2017 16:14:59 +0000
Message-ID: <23709.c288131344@nixpkgs.nixlore.dev>
In-Reply-To: <23709@nixpkgs.nixlore.dev>
References: <23709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23709#issuecomment-288131344
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would force build-at-evaluation-time. You can instead add a `runCommand` to `system.extraDependencies`  that checks this and fails.
