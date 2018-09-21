From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.16.2 -> 0.16.3
Date: Fri, 21 Sep 2018 04:40:25 +0000
Message-ID: <46891.c423411201@nixpkgs.nixlore.dev>
In-Reply-To: <46891@nixpkgs.nixlore.dev>
References: <46891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46891#issuecomment-423411201
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Thanks for the help backporting.  A version of bitcoin 0.15.2 has been tagged with a backported fix for this CVE for bitcoin 0.15.  I noticed that NixOS 17.09 looks like it might still be receiving updates.  Would you like me to make a patch upgrading to bitcoin to 0.15.2 on NixOS 17.09?
