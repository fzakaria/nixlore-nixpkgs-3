From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: service not restarted after config change
Date: Wed, 11 Jul 2018 14:14:08 +0000
Message-ID: <43341.c404184821@nixpkgs.nixlore.dev>
In-Reply-To: <43341@nixpkgs.nixlore.dev>
References: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341#issuecomment-404184821
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related #39118

IMO the best behavior would be to not restart the service and issue a warning indicating that it needs to be restarted manually. But that's also a big pain and may not work well on systems doing unattended upgrades. Maybe a config option to specify this behavior?
