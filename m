From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 10 Mar 2018 19:48:03 +0000
Message-ID: <36711.c372060100@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#issuecomment-372060100
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I add two commits, which introduce `mono4` and `mono5` defaults,  so if we can (if we want) promote these commits to 18.03, and right after change defaults to mono5 and mono5.10 (only on master) -- and look what will break.

I also have intention to refactor dotnetPackages to make them mono build' specific.
