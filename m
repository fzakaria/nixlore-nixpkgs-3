From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Tue, 20 Nov 2018 08:08:32 +0000
Message-ID: <40706.c440180530@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-440180530
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few hours of building Qt, I can confirm that your patch makes my cmake based project successfully compile and launch again. Thanks, I can now develop without a VM again.

We should also add this patch to the Qt 5.6 and 5.9 LTS versions and possibly backport this to fix Qt development on older channels.
