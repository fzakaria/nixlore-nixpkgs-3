From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk fail
Date: Thu, 17 Apr 2014 08:34:51 +0000
Message-ID: <2295.c40692627@nixpkgs.nixlore.dev>
In-Reply-To: <2295@nixpkgs.nixlore.dev>
References: <2295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2295#issuecomment-40692627
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I was fooled by xsession. Clearing XDG_DATA_DIRS let me reproduce the problem. I'm going to fix all gtk3 packages.
