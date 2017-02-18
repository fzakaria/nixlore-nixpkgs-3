From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: i3lock/xlockmore can no longer verify my password through PAM
Date: Sat, 18 Feb 2017 19:04:13 +0000
Message-ID: <22862.c280867461@nixpkgs.nixlore.dev>
In-Reply-To: <22862@nixpkgs.nixlore.dev>
References: <22862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22862#issuecomment-280867461
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right. My system follows the unstable channel, but my user's profile is based on `master`. Installing `i3lock`  from the system's version of Nixpkgs remedied the issue for me.
