From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] openssl: 1.1.1d -> 1.1.1e
Date: Thu, 02 Apr 2020 07:46:02 +0000
Message-ID: <82791.c607679117@nixpkgs.nixlore.dev>
In-Reply-To: <82791@nixpkgs.nixlore.dev>
References: <82791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82791#issuecomment-607679117
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, apparently this was reverted, and just the CVE-fixing patch applied to 19.09 (but probably not to 20.03 and master, and https://github.com/NixOS/nixpkgs/pull/82793 and https://github.com/NixOS/nixpkgs/pull/82789 are still open).

I'm fine with just the CVE-fixing patch for 19.09 (maybe for 20.03 as well), but how do we proceed on that? Where's the discussion happening?
