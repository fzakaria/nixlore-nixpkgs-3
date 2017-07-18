From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Announce NFS shares via Avahi
Date: Tue, 18 Jul 2017 09:08:25 +0000
Message-ID: <27217.c316004403@nixpkgs.nixlore.dev>
In-Reply-To: <27217@nixpkgs.nixlore.dev>
References: <27217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27217#issuecomment-316004403
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest taking the configuration under ```services.nfs.server.exports``` and turning it into an attribute set and then add a new attribute for avahi export.
