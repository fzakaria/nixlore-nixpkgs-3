From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Properly wrap Git commands that are implemented in Perl.
Date: Mon, 02 Oct 2017 12:14:07 +0000
Message-ID: <30001.c333516608@nixpkgs.nixlore.dev>
In-Reply-To: <30001@nixpkgs.nixlore.dev>
References: <30001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30001#issuecomment-333516608
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like that this manually lists perl programs instead of wrapping all programs (except git-svn and git-send-email) with a perl shebang.
