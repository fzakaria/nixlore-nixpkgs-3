From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 15 May 2019 13:07:39 +0000
Message-ID: <61321.c492646746@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-492646746
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point I think it might be a safe way to do that in an automated fashion when switching to a new generation - before starting systemd-timesyncd.

Agreed. But what happens on rollback or when you manually boot an older gen?
