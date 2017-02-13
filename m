From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE font letter missing problem on linux (not nixos)
Date: Mon, 13 Feb 2017 00:00:50 +0000
Message-ID: <22719.c279265948@nixpkgs.nixlore.dev>
In-Reply-To: <22719@nixpkgs.nixlore.dev>
References: <22719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22719#issuecomment-279265948
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running it with `java -Dswing.defaultlaf=javax.swing.plaf.metal.MetalLookAndFeel -jar foo.jar`. Does it fix your issue?
