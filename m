From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl start openvpn does not prompt for password
Date: Wed, 13 Nov 2013 13:43:37 +0000
Message-ID: <1203.c28394697@nixpkgs.nixlore.dev>
In-Reply-To: <1203@nixpkgs.nixlore.dev>
References: <1203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1203#issuecomment-28394697
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker No, this is exactly what systemd-ask-password is for (letting system services ask for passwords).
