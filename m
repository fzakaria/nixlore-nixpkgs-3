From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sat, 01 Apr 2017 10:02:25 +0000
Message-ID: <24172.c290910312@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-290910312
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other issue is that the display-manager keeps restarting even when I changed the systemd unit to not do restart. It makes it impossible to log into the account in text mode because the constant interruption of the DM starting. I'm not sure how to find out what triggers the display-mananger startup.
