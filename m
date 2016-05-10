From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: init at Debian version
Date: Tue, 10 May 2016 07:19:10 +0000
Message-ID: <15337.c218077977@nixpkgs.nixlore.dev>
In-Reply-To: <15337@nixpkgs.nixlore.dev>
References: <15337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15337#issuecomment-218077977
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm This script is not packaged separately. I understand you would prefer to fetch the entire Debian package, extract only this file, patch it, and install it (all as part of the build process)?

I guess I would have to override `unpackCmd` in the unpack phase.
