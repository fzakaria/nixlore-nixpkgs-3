From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: rename the module from PyQt5.sip back to sip
Date: Wed, 26 Dec 2018 04:39:22 +0000
Message-ID: <52897.c449902292@nixpkgs.nixlore.dev>
In-Reply-To: <52897@nixpkgs.nixlore.dev>
References: <52897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52897#issuecomment-449902292
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej You've convinced me that your approach is technically sound. But I still don't understand why we should insist on not providing `PyQt5.sip` module. We can provide both `sip` and `PyQt5.sip` without needing to do any patches, it seems.
