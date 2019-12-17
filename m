From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: remove
Date: Tue, 17 Dec 2019 14:42:36 +0000
Message-ID: <75821.c566570695@nixpkgs.nixlore.dev>
In-Reply-To: <75821@nixpkgs.nixlore.dev>
References: <75821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75821#issuecomment-566570695
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yeah, seems like there is no way. It seems that adding "(deprecated)" to the description of the package would be the first step.

We should definitively not just remove the package, as this might break nixos updates for people. I'd rather set the description to "(deprecated)" and, in the next release (nixos-20.03) remove rtv, but not like in the middle of the nixos year.

Maybe I would even schedule the removal for 20.09 rather than 20.03, because rtv still works afaik.
