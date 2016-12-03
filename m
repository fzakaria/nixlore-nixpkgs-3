From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 09:42:22 +0000
Message-ID: <20859.c264628974@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264628974
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The --with-pkexec works, so the program doesn't display the _pkexec must be setuid root_ anymore. However, I'm still getting the **Error launching OpenVPN subprocess**, which needs to be invetigated further.
