From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan3 as well
Date: Thu, 09 Apr 2020 12:27:09 +0000
Message-ID: <84802.c611500225@nixpkgs.nixlore.dev>
In-Reply-To: <84802@nixpkgs.nixlore.dev>
References: <84802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84802#issuecomment-611500225
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got most of the way there, but I got blocked by #84806 and there's another issue;
brscan3 puts/expects files in `/usr/local/Brother/sane` while brscan4 puts/expects files in `/etc/opt/brother/scanner/brscan4`. The former is not under `/etc`, so I can't just use `environment.etc` and I'm not sure what to do with that.
