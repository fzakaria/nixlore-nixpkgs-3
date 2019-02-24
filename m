From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.7.12
Date: Sun, 24 Feb 2019 01:49:15 +0000
Message-ID: <55890.c466725353@nixpkgs.nixlore.dev>
In-Reply-To: <55890@nixpkgs.nixlore.dev>
References: <55890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55890#issuecomment-466725353
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also failed on x64_64-linux this time. 
Looking at the full logs, there are several compiler errors both for Darwin and x64_64-linux. 
Not sure about the cause.
