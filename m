From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Sun, 06 Apr 2014 15:20:04 +0000
Message-ID: <2129.c39671029@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-39671029
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Regarding SINIT/RACM files, these are behind a "Click on this agreement to download the files"-kind of firewall at Intel.  Thus I could not find a suitable URL for them.

Since these are proprietary binaries, I thought it was appropriate to include the license.  If there is another appropriate place to re-package this kind of data, I can move it out of the tree.

The license allows redistribution, so the Intel "firewall" is a bit unfortunate.

Another option is to not deal with this at all.  Modern BIOSes are required to have the SINIT available anyways, so this is only in order to support some older motherboards.
