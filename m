From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Thu, 12 Jul 2018 15:52:54 +0000
Message-ID: <42871.c404560457@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404560457
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tenten8401 I slightly changed the patch, the service now starts by default and `pam` can be used. As stated in the commit message, `radius` is currently not possible since `nixpkgs` doesn't provide a client for this.
Could you retest this please? :)
