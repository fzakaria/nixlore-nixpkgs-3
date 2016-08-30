From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Tue, 30 Aug 2016 20:13:04 +0000
Message-ID: <18007.c243564810@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-243564810
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get LLDB building on 3.8 (and 3.8.1), I had to add a hardening workaround (see the first commit on #18130).  Since this was only needed after upstream changes not included in this branch were made,
it might be good to double-check if they are needed here as well.

I'm trying to build this now, will let you know how that goes :).
