From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl start openvpn does not prompt for password
Date: Wed, 13 Nov 2013 13:28:29 +0000
Message-ID: <1203.c28393674@nixpkgs.nixlore.dev>
In-Reply-To: <1203@nixpkgs.nixlore.dev>
References: <1203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1203#issuecomment-28393674
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, you should not expect from system startup daemon to have this kind of interaction with user? I don't think that shuld be considered as a bug. Use different method for starting up vpn client, like network-manager if you want password prompt.
