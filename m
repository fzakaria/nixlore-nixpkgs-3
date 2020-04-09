From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanimage segfault
Date: Thu, 09 Apr 2020 12:47:37 +0000
Message-ID: <84806.c611508729@nixpkgs.nixlore.dev>
In-Reply-To: <84806@nixpkgs.nixlore.dev>
References: <84806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84806#issuecomment-611508729
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch that, it wasn't because of scanning but because of the `brscan` backend that I enabled.
I'm having a hard time debugging why. Perhaps @jraygauthier could provide some insight?
