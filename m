From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 17 May 2016 13:17:07 +0000
Message-ID: <15361.c219714132@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-219714132
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses /root/.config/transmission-daemon/ (as i can see from logs)
I copied all from /root/.config/transmission-daemon to /var/lib/transmission
Now it works...
And transmission service is running under transmission user (not under root!).
Hmm. What the luck it is?
