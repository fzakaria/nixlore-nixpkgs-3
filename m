From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: additional dictionaries for wps-office
Date: Sun, 05 Apr 2020 09:08:56 +0000
Message-ID: <84327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84327
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This isn't a bug report, but I can't seen an option to file a feature request and that is what this is. I want WPS Office to have additional dictionaries available, and there is a way to achieve this. This [repository directory](https://github.com/wps-community/wps_community_website/tree/master/root/download/dicts) has zip archives, that if decompressed and their contents placed in $out/usr/lib/office6/dicts/spellcheck, should add these dictionaries to WPS Office. The AUR has a package that does this for the UK English dictionary (en-GB.zip) and it works perfectly. I'm afraid I don't know how to do this for nixpkgs myself, I don't really know enough about Nix packaging to do this.

@Ninlives: pinging you as this is your package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84327
