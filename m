From: "sgso" <sgso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NixOS on Hetzner
Date: Tue, 04 Oct 2016 20:53:10 +0000
Message-ID: <13327.c251510114@nixpkgs.nixlore.dev>
In-Reply-To: <13327@nixpkgs.nixlore.dev>
References: <13327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13327#issuecomment-251510114
X-GitHub-Login: sgso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest way to install NixOS on Hetzner is to make NixOps do the hard work. Once it's finished, do a root login through NixOps, generate a local configuration and take over the system.
