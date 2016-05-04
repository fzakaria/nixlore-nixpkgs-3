From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: call /var/setuid-wrappers/sendmail instead of /usr/sbin/sendmail
Date: Wed, 04 May 2016 14:12:04 +0000
Message-ID: <15217.c216877468@nixpkgs.nixlore.dev>
In-Reply-To: <15217@nixpkgs.nixlore.dev>
References: <15217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15217#issuecomment-216877468
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `sendmail` from $PATH would be nice, but not essential, since there are probably not many non-NixOS users of `mdadm` in Nixpkgs.
