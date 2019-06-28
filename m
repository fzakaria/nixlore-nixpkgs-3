From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] phpfpm: do not run anything as root
Date: Fri, 28 Jun 2019 02:00:43 +0000
Message-ID: <63156.c506571791@nixpkgs.nixlore.dev>
In-Reply-To: <63156@nixpkgs.nixlore.dev>
References: <63156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63156#issuecomment-506571791
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I'm having a few issues with this module now.

Also, I don't recall why the socket location was changed from `/run/phpfpm/` to `/run/phpfpm-${name}`. This is a breaking change and I can't seem to remember the justification for it at the moment. Something to do with permissions?
