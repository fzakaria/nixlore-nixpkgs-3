From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.security.oath: new module
Date: Thu, 25 Feb 2016 10:10:02 +0000
Message-ID: <13434.c188703885@nixpkgs.nixlore.dev>
In-Reply-To: <13434@nixpkgs.nixlore.dev>
References: <13434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13434#issuecomment-188703885
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have options `security.pam.enableOATH` and `security.oath.*`. Maybe these should be unified? (E.g. the former renamed to `security.pam.oath.enable` and the latter moved to `security.pam.oath`.)
