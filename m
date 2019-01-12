From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] [Staging] xorg: updates and cleanup
Date: Sat, 12 Jan 2019 10:31:45 +0000
Message-ID: <53127.c453736829@nixpkgs.nixlore.dev>
In-Reply-To: <53127@nixpkgs.nixlore.dev>
References: <53127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53127#issuecomment-453736829
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only remaining regressions AFAIK are three ancient xf86-video drivers, which seems a fine state to me.  Feel free to try fixing them;  I see some very recent git commits (at least) for one of them (but no release yet), so perhaps that would be enough...
