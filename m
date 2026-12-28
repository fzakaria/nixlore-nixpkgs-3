From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: enable structuredAttrs
Date: Mon, 28 Dec 2026 03:00:53 +0000
Message-ID: <607798.c8137373993@nixpkgs.nixlore.dev>
In-Reply-To: <607798@nixpkgs.nixlore.dev>
References: <607798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607798#issuecomment-8137373993
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228030053.9V40S-aFSycA3zS9c56JkxcDpqpmRfx_Bqr8N0GpAlk@z>

Yeah, that was a bit trigger-happy, I noted I wasn't sure yet what was going on with the failure. I think I do now and I'm testing a possible solution. It's very late for me so if this isn't it I'll have to look into it tomorrow. Depending on the outcome I'll make a followup PR or a revert PR. The good news is that the other two failures are revdeps of OVMFFull so they should also get fixed.
