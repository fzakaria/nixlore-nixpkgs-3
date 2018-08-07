From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl advertises options it doesn't implement
Date: Tue, 07 Aug 2018 09:54:04 +0000
Message-ID: <44595.c411001905@nixpkgs.nixlore.dev>
In-Reply-To: <44595@nixpkgs.nixlore.dev>
References: <44595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44595#issuecomment-411001905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just close this. It is a minor thing that might even be intentional – having `--help` change across builds might be confusing.
