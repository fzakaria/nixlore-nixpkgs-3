From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Tue, 21 Nov 2017 05:56:11 +0000
Message-ID: <31843.c345924996@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-345924996
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> why not use firefox-bin which is produced by patching the library paths into the official Mozilla binary releases?
>
>What's the downside to this?

I guess the likely scenarios of problems after dependency updates are 
slightly different for builds and for dependency patching. Of course,
Firefox has a good chance to be fixed quite quickly.
