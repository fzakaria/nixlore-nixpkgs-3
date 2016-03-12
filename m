From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Sat, 12 Mar 2016 17:57:25 +0000
Message-ID: <13843.c195781181@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-195781181
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the run-time error turned out to be caused by PaX, so kdevelop probably needs some paxmarkings, but that's a different issue entirely.

I'd be happy to merge this if you can confirm that it works on a fairly recent checkout of nixpkgs.
