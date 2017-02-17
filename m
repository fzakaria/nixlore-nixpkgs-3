From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo DBus configuration
Date: Fri, 17 Feb 2017 10:14:20 +0000
Message-ID: <22864.r22460338@nixpkgs.nixlore.dev>
In-Reply-To: <22864@nixpkgs.nixlore.dev>
References: <22864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864#pullrequestreview-22460338
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a neat piece of code, but I am not sure this is worth it. It's a +108 −39 diff that introduces xsl scripts. I think sed is better understood by maintainers.

Anyway, having makeDbusConf at top-level needs to be changed.
