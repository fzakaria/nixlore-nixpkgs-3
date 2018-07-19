From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Thu, 19 Jul 2018 15:04:28 +0000
Message-ID: <42677.c406308894@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-406308894
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Personally, I set XCOMPOSECACHE in /etc/profile, though I imagine you could do it on a per-user basis with ~/.xprofile or ~/.pam_environment
