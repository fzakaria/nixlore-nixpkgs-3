From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 17 Mar 2017 09:01:59 +0000
Message-ID: <22914.c287301569@nixpkgs.nixlore.dev>
In-Reply-To: <22914@nixpkgs.nixlore.dev>
References: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914#issuecomment-287301569
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea of the symlink fix is just to make `/var/setuid-wrappers` a symlink to `/run/wrappers/bin`
