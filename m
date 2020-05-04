From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] domoticz: init at 2020.2
Date: Mon, 04 May 2020 10:07:02 +0000
Message-ID: <86404.c623375471@nixpkgs.nixlore.dev>
In-Reply-To: <86404@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404#issuecomment-623375471
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outputs are now in `$out/bin` and `$out/share/domoticz`. I found an undocumented command line parameter allowing the binary to find its static files.
