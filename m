From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Thu, 30 Jan 2020 17:16:43 +0000
Message-ID: <78880.c580359684@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-580359684
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, apparently it needs to be built with speechd support:

https://salsa.debian.org/mozilla-team/firefox/blob/43662dc37d3a4ee1d372ff6fd3edd6123da0b668/dom/media/webspeech/synth/moz.build#L57-58
