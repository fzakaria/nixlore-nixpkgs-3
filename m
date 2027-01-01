From: "Colecf" <Colecf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildFHSEnv: /etc/localtime symlink to /.host-etc/localtime hides the zone name, so Java falls back to GMT
Date: Fri, 01 Jan 2027 05:15:43 +0000
Message-ID: <610050.c8273758477@nixpkgs.nixlore.dev>
In-Reply-To: <610050@nixpkgs.nixlore.dev>
References: <610050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610050#issuecomment-8273758477
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101051543.eXP6hg1b24-UBiw2g79nIqHM4R6br1KcxfajR1zfzKs@z>

I'm assuming "may not be" means "might not be". The openjdk code also has an explicit check if it's a symlink, and a comment saying "If it's a symlink...".

The manpage also says "It should be an absolute or relative symbolic link" not "It must be".
