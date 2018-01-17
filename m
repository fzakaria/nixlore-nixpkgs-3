From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening luks devices fails when all have keyfiles set
Date: Wed, 17 Jan 2018 04:34:30 +0000
Message-ID: <29142.c358194476@nixpkgs.nixlore.dev>
In-Reply-To: <29142@nixpkgs.nixlore.dev>
References: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142#issuecomment-358194476
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still fails sometimes for a luks on lvm setup.

When I boot the machine without automatic luks unlocking, the corresponding lvm vg is not activated sometimes. I guess that causes the issue with unlocking the device during boot.
