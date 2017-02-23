From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-mailwatch-plugin: init at 1.2.0
Date: Thu, 23 Feb 2017 18:00:50 +0000
Message-ID: <22562.c282070423@nixpkgs.nixlore.dev>
In-Reply-To: <22562@nixpkgs.nixlore.dev>
References: <22562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22562#issuecomment-282070423
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this plugin stores passwords in plaintext in the users home environment. Should we warn users about this? I, personally, have no problem with that because my disks are always encrypted, but others might find that problematic.
