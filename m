From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 14.1.3399 -> 14.2.2558
Date: Mon, 08 Apr 2019 11:22:06 +0000
Message-ID: <58899.c480791470@nixpkgs.nixlore.dev>
In-Reply-To: <58899@nixpkgs.nixlore.dev>
References: <58899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58899#issuecomment-480791470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported as 99af80a476a1dbbf1ada29deaa0f9c04b6569465. According to the [changelog](https://community.teamviewer.com/t5/Change-Log-Linux/Linux-v14-2-2558-Full-Change-Log/m-p/58320#M25) some cases where the application crashes were fixed, so this should be backported.

(It took me some time as I had to build a new QT on `release-19.03`).
