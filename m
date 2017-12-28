From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Thu, 28 Dec 2017 02:42:41 +0000
Message-ID: <33116.c354217728@nixpkgs.nixlore.dev>
In-Reply-To: <33116@nixpkgs.nixlore.dev>
References: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116#issuecomment-354217728
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I just needed an `addSSL` for the virtualhost. Too many SSL-related options :\
