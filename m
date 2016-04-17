From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Secure NFS configuration
Date: Sun, 17 Apr 2016 23:57:45 +0000
Message-ID: <14785.c211131398@nixpkgs.nixlore.dev>
In-Reply-To: <14785@nixpkgs.nixlore.dev>
References: <14785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14785#issuecomment-211131398
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm pretty happy with current NixOS module for NFSv3 (non-secure) running in my home LAN.

For now you can fill those files by using configuration option `environment.etc."hosts.allow".text = "foo"`. Of course, it would be nice to have the module support them instead. Probably we should highlight that we support only NFSv3 out of the box for now.

EDIT: sorry, I thought that these files are usable only with NFSv4 but after more reading my understanding looks incorrect.
