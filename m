From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Wed, 21 Nov 2018 07:29:32 +0000
Message-ID: <40706.c440564420@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-440564420
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric This must be patched also for 5.6 + 5.9 LTS versions on master, since they are still available for install using Qt56.full and Qt59.full. I verified that both are broken, but did not have the time to build Qt with your patch for 5.6 and 5.9 to check if it fixes them. 

In backports, this should be patched for 5.6 + 5.9 LTS and whatever the latest Qt version is at the time in the channel.
