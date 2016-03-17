From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Thu, 17 Mar 2016 19:58:27 +0000
Message-ID: <13901.c198058215@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198058215
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Strange. My mac did download the PPD.  I mean, once I installed the printer on mac, a PPD file appeared into /etc/cups/ppd on my mac.

About certs. Possibly those /etc/cups/ssl certificates should be created automatically, and somehow I managed to miss them.
