From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Thu, 02 Nov 2017 10:18:43 +0000
Message-ID: <31102.c341376706@nixpkgs.nixlore.dev>
In-Reply-To: <31102@nixpkgs.nixlore.dev>
References: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102#issuecomment-341376706
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks pretty easy to do: appending a `source $out/share/doc/mutt/samples/gpg.rc` in the Muttrc file should do it. I don't have much time right now, maybe next week.
