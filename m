From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Wed, 06 Apr 2016 01:00:54 +0000
Message-ID: <14372.c206058465@nixpkgs.nixlore.dev>
In-Reply-To: <14372@nixpkgs.nixlore.dev>
References: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-206058465
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it looks like `switch-to-configuration` will indeed remount file systems if necessary so that might work. I will test, however I'm hampered by trunk going through a rebuild right now ... so waiting for stuff to compile ...
