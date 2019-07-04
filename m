From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: Can't connect to VPN
Date: Thu, 04 Jul 2019 12:09:28 +0000
Message-ID: <64259.c508459517@nixpkgs.nixlore.dev>
In-Reply-To: <64259@nixpkgs.nixlore.dev>
References: <64259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64259#issuecomment-508459517
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So for any connection to work you have to use Store the password for all users or enter it manually every time.

It works for the vpnc connection, but i still have issues with OpenVPN.

My home vpn uses certificates without password. But when i have no password set, i still get this error. When i set "1" as password, it tries to connect, but fails. I could configure a password, but i'm not at home the next days and it's also just a workaround.

I'm also not able to save an empty password field. It was possible in 2 cases out of about 50!
