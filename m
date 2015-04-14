From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS (postfix) places mail in /var/spool/mail but $MAIL points to /var/mail/*
Date: Tue, 14 Apr 2015 11:45:58 +0000
Message-ID: <7336.c92780306@nixpkgs.nixlore.dev>
In-Reply-To: <7336@nixpkgs.nixlore.dev>
References: <7336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7336#issuecomment-92780306
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "$MAIL points to /var/mail". `$MAIL` is undefined on my NixOS system. No variable in my `declare -p` environment mentions neither `/var/mail` nor `/var/spool/mail`. To me, it looks more likely that `mutt` has that default path compiled in; I don't believe `bash` has anything to do with that.
