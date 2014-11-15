From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Sat, 15 Nov 2014 11:31:31 +0000
Message-ID: <4981.c63169270@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981#issuecomment-63169270
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no, I just put in optionalStr and checked that it would work with my config. I'll try null and fix the type.
