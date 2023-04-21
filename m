From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing users.extraUsers.<user>.openssh.authorizedKeys.keys does not remove /etc/ssh/authorized_keys.d/<user>
Date: Fri, 21 Apr 2023 16:08:11 +0000
Message-ID: <2559.c1518046816@nixpkgs.nixlore.dev>
In-Reply-To: <2559@nixpkgs.nixlore.dev>
References: <2559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2559#issuecomment-1518046816
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~No that isn't quite right. That is a file, not a directory, but it does seem to keep the old keys. I haven't looked at the derivation; perhaps they are added to the file but never removed.~~ I think I'm wrong about this issue.
