From: "maninalift" <maninalift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Tue, 14 Mar 2017 21:16:36 +0000
Message-ID: <19703.c286563416@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-286563416
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify - the issues that I had related to not running the php from the same directory as the app state were firstly the apps directory which is mentioned above (I have checked the code of nextcloud and it is hard-coded to use <web root>/apps for this) and secondly finding a way to run the command-line setup  script.

I still haven't managed to set up a working nextcloud config in nixos, so any progress on this very much appreciated. Thank you for your work.

PS you may also want to bump the nextcloud version to 11.0.2.
