From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Thu, 31 Jan 2019 19:09:29 +0000
Message-ID: <50254.c459467560@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-459467560
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the upgrade to 18.09, I have added this logon script, and this has not been an issue for me. It's a little bit cleaner than pkill:
`sleep 3 ; systemctl --user stop gvfs-daemon`
