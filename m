From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iojs: Update to 1.8.1
Date: Tue, 19 May 2015 21:48:45 +0000
Message-ID: <7508.c103676635@nixpkgs.nixlore.dev>
In-Reply-To: <7508@nixpkgs.nixlore.dev>
References: <7508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7508#issuecomment-103676635
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't need to override configrePhase since I found an undocumented switch (and documented it), but it was still failing, and I've giving up. I've filed #7907 if anybody else wants to tackle this.
