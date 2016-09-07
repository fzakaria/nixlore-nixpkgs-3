From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Wed, 07 Sep 2016 12:19:00 +0000
Message-ID: <18209.c245262574@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-245262574
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please backport #18334 to fix linphone. 
Somehow the `i686` build is broken again on master (after building successfully once) due to a dependency (`belle-sip`) not building anymore, not sure if release 16.09 is also affected :disappointed:
