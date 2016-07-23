From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSMTP (networking.defaultMailServer) does not supply "/var/setuid-wrappers/sendmail"
Date: Sat, 23 Jul 2016 15:45:36 +0000
Message-ID: <9759.c234724897@nixpkgs.nixlore.dev>
In-Reply-To: <9759@nixpkgs.nixlore.dev>
References: <9759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9759#issuecomment-234724897
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. If you do a search on [`/var/setuid-wrappers/sendmail`](https://github.com/NixOS/nixpkgs/search?utf8=✓&q=%2Fvar%2Fsetuid-wrappers%2Fsendmail) most packages refer to this path. In the ssmtp this is still not supplied.
