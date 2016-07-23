From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSMTP (networking.defaultMailServer) does not supply "/var/setuid-wrappers/sendmail"
Date: Sat, 23 Jul 2016 15:50:08 +0000
Message-ID: <9759.c234725143@nixpkgs.nixlore.dev>
In-Reply-To: <9759@nixpkgs.nixlore.dev>
References: <9759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9759#issuecomment-234725143
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, sounds like `services.mail.sendmailSetuidWrapper` will fix this. Maybe we should add some documentation to the `networking.defaultMailServer`.

I'll add the doc.
