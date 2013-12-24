From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc is built without samba support (contrary to build deps)
Date: Tue, 24 Dec 2013 21:05:36 +0000
Message-ID: <1341.c31184963@nixpkgs.nixlore.dev>
In-Reply-To: <1341@nixpkgs.nixlore.dev>
References: <1341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1341#issuecomment-31184963
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because .pc files for pkg-config aren't installed by samba 
derivation... just in case someone gets to fix this.
