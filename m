From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: build fail on current master, validity error for options-db.xml
Date: Sat, 12 Apr 2014 18:30:18 +0000
Message-ID: <2229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2229
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error:

```
building /nix/store/5apxn2sg2m3r71wwvynmm5gbsqgrfr9p-options-db.xml
/nix/store/9kmmzaz675v42n7hgwfszmqjgv0fzkrz-options-to-docbook.xsl:22: validity error : xml:id : attribute value {generate-id(attr[@name = 'name']/string/@value)} is not an NCName
string/@value)}" xlink:href="#{generate-id(attr[@name = 'name']/string/@value)}"
                                                                               ^
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2229
