From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Thu, 17 Mar 2016 19:55:38 +0000
Message-ID: <13901.c198057399@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198057399
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, I thought that I can set PPD on the server and then all clients would just get it from there automatically. Instead what I found is:
1. There is no way (from what I've seen) to have CUPS clients get PPDs from the server automatically.
2. One can't setup same printer PPD on both a client and a server -- it garbles output (but I haven't tried to do so -- read it on ArchWiki).
