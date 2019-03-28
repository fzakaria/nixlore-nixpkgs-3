From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: 0.6.5 -> 0.7.1
Date: Thu, 28 Mar 2019 15:20:44 +0000
Message-ID: <56575.c477641684@nixpkgs.nixlore.dev>
In-Reply-To: <56575@nixpkgs.nixlore.dev>
References: <56575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56575#issuecomment-477641684
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit I noticed mailcatcher 0.7.1 has been released. Can you please bump?
@Ma27 Incompatible change in the web server from 0.6 series to 0.7 series. Actual email message content no longer available under /messages/1.json, but instead /messages/1.source.

https://github.com/NixOS/nixpkgs/pull/58489
