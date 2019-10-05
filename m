From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surf: dmenu and xprop missing from PATH
Date: Sat, 05 Oct 2019 07:43:49 +0000
Message-ID: <70410.c538626594@nixpkgs.nixlore.dev>
In-Reply-To: <70410@nixpkgs.nixlore.dev>
References: <70410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70410#issuecomment-538626594
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want to have a wrapped surf, which includes dmenu and xprop.
Should it wrapped so dmenu and xprop get a default and is overruled by our environment?
I think xprop is a system function and dmenu is more or less controlled by the user, since it has no configuration file.
