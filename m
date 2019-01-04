From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Is adb really governed by the android sdk license?
Date: Fri, 04 Jan 2019 14:22:42 +0000
Message-ID: <53403.c451456721@nixpkgs.nixlore.dev>
In-Reply-To: <53403@nixpkgs.nixlore.dev>
References: <53403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53403#issuecomment-451456721
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok. The programs.adb option actually includes `androidenv.androidPkgs_9_0.platform-tools`, which explains the license. Maybe this should be documented?
