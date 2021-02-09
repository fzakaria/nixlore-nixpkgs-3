From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: cleanup & fix eval error when systemd=null
Date: Tue, 09 Feb 2021 16:08:33 +0000
Message-ID: <62660.c776053427@nixpkgs.nixlore.dev>
In-Reply-To: <62660@nixpkgs.nixlore.dev>
References: <62660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62660#issuecomment-776053427
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I used it for a minimal Linux appliance that needed LVM2 but not systemd et al, so this was really part of a larger patch set that sought to allow stuff to be built without "unnecessary" (for my purposes) deps.  A version that supports static linking sounds great.
