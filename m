From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Fri, 15 May 2015 11:28:20 +0000
Message-ID: <6303.c102374092@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-102374092
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, Nixpkgs in staging now uses passAsFile and I tested it by creating a 1.5MB text file with it.
