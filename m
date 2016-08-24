From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Wed, 24 Aug 2016 06:00:56 +0000
Message-ID: <7525.c241965519@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-241965519
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@palinek Now that I look at it again, no, I think it's probably fine for submitting to Qt upstream.  The inelegant part is that the maximum number of directories is hardcoded (I increased it from 4 to 40), rather than using a dynamic array.  But that's not a big deal.  I'll see about doing that next week (on vacation now).
