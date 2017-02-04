From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Sat, 04 Feb 2017 13:32:45 +0000
Message-ID: <22225.c277446131@nixpkgs.nixlore.dev>
In-Reply-To: <22225@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#issuecomment-277446131
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. If it needs root only to perform file operations as any user, it ought to be possible to limit the capabilities somewhat at least, but, again, only bother if it's likely to be deployed on anything but a dedicated closed-off system.
