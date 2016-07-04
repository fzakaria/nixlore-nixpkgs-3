From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi-0.8.19 SASL auth unable to locate certificate
Date: Mon, 04 Jul 2016 21:16:44 +0000
Message-ID: <16651.c230355044@nixpkgs.nixlore.dev>
In-Reply-To: <16651@nixpkgs.nixlore.dev>
References: <16651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16651#issuecomment-230355044
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra You are absolutely correct. I was too focused on getting this to work with my old configuration file. It works if I try with a plain config. Closing this issue.

Edit: Cause for the error was hard-coding `ssl_capath` in the server definition, even though it pointed to the right directory.
