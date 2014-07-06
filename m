From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-xkb-plugin fails to find xkbcomp (via libxklavier)
Date: Sun, 06 Jul 2014 13:49:57 +0000
Message-ID: <3173.c48112300@nixpkgs.nixlore.dev>
In-Reply-To: <3173@nixpkgs.nixlore.dev>
References: <3173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3173#issuecomment-48112300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm investigating it; looks like a problem in path settings of our `libxklavier`.
