From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A way to build updated VMs for other distros
Date: Thu, 04 Feb 2016 06:38:36 +0000
Message-ID: <12807.c179671354@nixpkgs.nixlore.dev>
In-Reply-To: <12807@nixpkgs.nixlore.dev>
References: <12807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12807#issuecomment-179671354
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I misunderstood what is going on here. filelists.xml.gz in http://vault.centos.org/6.5/updates/x86_64/repodata/ could be fetched, compared and merged into primary.xml.gz I think; before building, if it exists.
Fedora offer a cloud version now https://getfedora.org/en/cloud/download/ I guess cloud images should be used for vms. That is their purpose. Same goes for cent. No idea what debian offer if anything.
