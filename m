From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support samba in lightweight version
Date: Wed, 22 Oct 2014 23:47:32 +0000
Message-ID: <4625.c60173674@nixpkgs.nixlore.dev>
In-Reply-To: <4625@nixpkgs.nixlore.dev>
References: <4625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4625#issuecomment-60173674
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An idea -- I can tie "samba" dependency to some configuration variable instead and leave the default behaviour. Then people who need it would use "config.gvfs.minimalSamba" or something like this -- it will at least minimize the effort needed to have samba in Xfce.
