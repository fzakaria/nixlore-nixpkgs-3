From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing via hplip fails because cupsext can't be found
Date: Sun, 12 Nov 2017 12:44:34 +0000
Message-ID: <31489.c343734642@nixpkgs.nixlore.dev>
In-Reply-To: <31489@nixpkgs.nixlore.dev>
References: <31489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31489#issuecomment-343734642
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I'm not at my office right now which means I can't connect to the printer I tried upgrading `hplip` from 3.16.11 to 3.17.10 and printing a test page. The process looks like to go further than before right to the point where it tries to connect to the printer and then obviously fails.

I will try this again tomorrow at the office.

@ttuegel  if it works I believe we just have to cherry pick your ec62d5462dce070f9a1587255e6d418e77a8612e and 721e07ea99573cb242a0df6c00f260471e12388b on `release-17.09`.
