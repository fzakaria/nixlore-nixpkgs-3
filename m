From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Tue, 02 Dec 2014 21:15:43 +0000
Message-ID: <5101.c65305915@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-65305915
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sunday I tried the staging branch (ea1dd9fd4a44228f02ef3916968425a1fca65483) with `videoDrivers = [ "ati" ]` and saw similar behaviour.  (Similar messages in dmesg, and monitors went to sleep.)
