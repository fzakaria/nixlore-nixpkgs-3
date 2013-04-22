From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add amdapp-sdk, amdadl-sdk and cgminer
Date: Mon, 22 Apr 2013 09:37:19 +0000
Message-ID: <452.c16773645@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452#issuecomment-16773645
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready to be pulled in. Still some things needs to be fixed in future:
- Test x86 support, before we can do that, ati_unfree drivers must be x86 supported, currently are not
- Fix reaper to compile code located in store, not from current folder(needs fixing reaper)
- Test with nvidia, to do that i need nvidia graphic card

Note: Please first merge #462 this one takes ATI driver patches from there
