From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 prints printf usage on run
Date: Tue, 16 Jul 2019 08:54:55 +0000
Message-ID: <63751.c511728414@nixpkgs.nixlore.dev>
In-Reply-To: <63751@nixpkgs.nixlore.dev>
References: <63751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63751#issuecomment-511728414
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it should probably be `printf %s "$_tmp"` instead?
