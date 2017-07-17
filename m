From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx module doesn't support vhosts on both regular and ssl
Date: Mon, 17 Jul 2017 10:53:42 +0000
Message-ID: <27442.c315723664@nixpkgs.nixlore.dev>
In-Reply-To: <27442@nixpkgs.nixlore.dev>
References: <27442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27442#issuecomment-315723664
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically what #27426 does. Could you test if ACME works with `addSSL`?
