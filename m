From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rework postfix module and package
Date: Sun, 10 Jan 2016 09:31:24 +0000
Message-ID: <12293.c170329445@nixpkgs.nixlore.dev>
In-Reply-To: <12293@nixpkgs.nixlore.dev>
References: <12293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12293#issuecomment-170329445
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to move the stuff from /var/postfix to /var/lib/postfix if only the former exists to not break too many setups.
