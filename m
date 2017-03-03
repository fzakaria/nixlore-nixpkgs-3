From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Fri, 03 Mar 2017 03:52:57 +0000
Message-ID: <22241.c283858480@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-283858480
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's going to need updating to compile against Linux 4.10.  For now you should use 4.9.  Is it still the default?

I did manage to get it to compile with 4.10-rc7 at one point, but I had stability problems and didn't have time to investigate them.
