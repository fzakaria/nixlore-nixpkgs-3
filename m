From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 5
Date: Wed, 19 Oct 2016 16:57:22 +0000
Message-ID: <19678.c254874566@nixpkgs.nixlore.dev>
In-Reply-To: <19678@nixpkgs.nixlore.dev>
References: <19678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19678#issuecomment-254874566
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that Chromium is transitioning to GN and are phasing out GYP, so the newer versions come with a pretty broken GYP build. I've pushed a WIP branch a few days ago to https://github.com/aszlig/nixpkgs/tree/chromium-gn, but haven't picked up on it because I'm currently moving. Cc: @bendlas
