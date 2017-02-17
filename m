From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo DBus configuration
Date: Fri, 17 Feb 2017 10:26:56 +0000
Message-ID: <22864.c280613618@nixpkgs.nixlore.dev>
In-Reply-To: <22864@nixpkgs.nixlore.dev>
References: <22864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864#issuecomment-280613618
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, I did not fully understand the motivation explained in the OP. If you really need to rewrite the xml, then xsl is a good option.
Nice work !

I still think that makeDBusConfig should not be toplevel ;-)
