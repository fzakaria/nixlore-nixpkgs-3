From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia:Bump to 358.16
Date: Fri, 15 Jan 2016 06:44:42 +0000
Message-ID: <12272.c171884299@nixpkgs.nixlore.dev>
In-Reply-To: <12272@nixpkgs.nixlore.dev>
References: <12272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12272#issuecomment-171884299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can some of you try suspend-to-RAM? I got black X screen on resume. That was happening often before, but I was always able to get around it by switching to text terminals and back or by the key for reconfiguring displays. Not this time. The text consoles still worked, though, and `systemctl restart display-manager` got me back (but I lost the X session).
