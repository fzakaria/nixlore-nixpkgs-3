From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.time manpage broken
Date: Tue, 04 Oct 2016 08:03:16 +0000
Message-ID: <18986.c251320877@nixpkgs.nixlore.dev>
In-Reply-To: <18986@nixpkgs.nixlore.dev>
References: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986#issuecomment-251320877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it gets groff passed as nroff in the configure phase, maybe it treats this differently in this case.
