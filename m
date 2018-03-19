From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Mon, 19 Mar 2018 19:34:21 +0000
Message-ID: <37352.c374341108@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374341108
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting it at top-level is tradition, for reasons I'm not sure I can claim to fully understand.  Although it does make it easier to see this needs a special version and handle accordingly when doing things like updating default llvmPackages version :).  Also makes overriding version used more natural, instead of "zig.override { llvmPackages_6 = llvmPackages_5; }" or something :).
