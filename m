From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Sun, 07 May 2017 18:44:23 +0000
Message-ID: <25583.c299726009@nixpkgs.nixlore.dev>
In-Reply-To: <25583@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#issuecomment-299726009
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to do:

- [ ] the script may downgrade a package. Compare versions
- [ ] deal better with extensions.
- [ ] maybe clean up `extract_relevant_nix_data` which I recycled from elsewhere
- [ ] recurse into directories instead appending `/default.nix`?
