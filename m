From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Sat, 20 Apr 2019 09:19:59 +0000
Message-ID: <57017.c485076479@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-485076479
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to reproduce the segfault we did observe with this rebased onto  currentmaster. After 6 rebuilds there hasn't been a single segfault. Currently trying to reproduce it on another machine but that also succeeded for a few times. I hope this isn't due to the host being on nixos-19.03 now...

@lilyball can you apply the mentioned fix to cargo to figure out if this package (and the users) work on master for Darwin? I do not own any of that hardware :/
