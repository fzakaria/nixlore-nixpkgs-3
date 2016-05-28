From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shinken: init at 2.4.3
Date: Sat, 28 May 2016 10:04:33 +0000
Message-ID: <14283.c222300707@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283#issuecomment-222300707
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had a look at this. In setup.py there is a lot of custom code on where to install files to while most of this is normally taken care of by setuptools.
