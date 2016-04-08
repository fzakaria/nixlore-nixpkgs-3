From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 11:47:23 +0000
Message-ID: <14530.c207396727@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207396727
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, just stepping through one more time to make sure all of it is actually required.

The build inputs should remain conditional, right? They're only required for gcc plugins to work, as far as I can tell.
