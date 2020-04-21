From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Tue, 21 Apr 2020 08:30:25 +0000
Message-ID: <82693.c617035274@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-617035274
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I indeed forgot the "-x", should be fixed now.

#85556 commits should definitively also be cherry-picked, given the problems with 6.1.4 guest additions.
