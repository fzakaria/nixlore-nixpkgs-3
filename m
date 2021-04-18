From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Sun, 18 Apr 2021 19:59:24 +0000
Message-ID: <8989.c822051504@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-822051504
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caught my attention because by trying to rebuild PAM with debugging enabled in sshd (not sure if thats even sufficient, and also ridiculous as well, but ...), it causes a rebuild of polkit, spidermonkey, the rust compiler (i think?).
