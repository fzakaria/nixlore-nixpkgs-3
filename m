From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] P4Merge init 18.2
Date: Sat, 19 May 2018 20:55:13 +0000
Message-ID: <40789.c390432093@nixpkgs.nixlore.dev>
In-Reply-To: <40789@nixpkgs.nixlore.dev>
References: <40789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40789#issuecomment-390432093
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at the existing `p4v` package, it  includes `p4merge` but needs updating to build. 
If that works, I'd recommend using `p4v` instead of adding an extra package which essentially is just a subset.
