From: "scaredmushroom" <scaredmushroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: rebuild does not change adminpass
Date: Sun, 05 Apr 2020 10:03:50 +0000
Message-ID: <84256.c609391190@nixpkgs.nixlore.dev>
In-Reply-To: <84256@nixpkgs.nixlore.dev>
References: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256#issuecomment-609391190
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be possible with occ. There is a specific command [occ user:resetpassword admin](https://docs.nextcloud.com/server/15/admin_manual/configuration_user/reset_admin_password.html)
 with the option to get the password from env.
I'm willing to tinker around a bit and see if I could make some values idempotently change without messing around with nextclouds internal behavior. 

Should I open an issue for discussion for that or just publish the branch later?
