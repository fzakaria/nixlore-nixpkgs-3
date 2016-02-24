From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better dconf support, and removal from packages
Date: Wed, 24 Feb 2016 23:20:18 +0000
Message-ID: <11239.c188511658@nixpkgs.nixlore.dev>
In-Reply-To: <11239@nixpkgs.nixlore.dev>
References: <11239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11239#issuecomment-188511658
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could we have the dconf package set the GSETTINGS_BACKEND on install like cacert does for SSL_CERT_FILE ? then it can be installed either as a user or in the system.
