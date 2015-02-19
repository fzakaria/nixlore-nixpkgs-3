From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: D-Bus connection created before QCoreApplication
Date: Thu, 19 Feb 2015 19:29:19 +0000
Message-ID: <6405.c75118940@nixpkgs.nixlore.dev>
In-Reply-To: <6405@nixpkgs.nixlore.dev>
References: <6405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6405#issuecomment-75118940
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting these for a very long time. This suggests it's a harmless Qt-4.8 problem: https://bugs.kde.org/show_bug.cgi?id=297020
