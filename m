From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the Profile Sync Daemon Package & NixOS Module
Date: Sat, 13 Dec 2014 15:02:32 +0000
Message-ID: <5316.c66879001@nixpkgs.nixlore.dev>
In-Reply-To: <5316@nixpkgs.nixlore.dev>
References: <5316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5316#issuecomment-66879001
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, /run is supposed to be tmpfs, no guarantees but that's the idea. 

Any reason you didn't change the first two strings? 

Anyway, good to go, thanks!
