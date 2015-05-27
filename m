From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh authentification passphrase request
Date: Wed, 27 May 2015 23:17:35 +0000
Message-ID: <8028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8028
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since I switched to unstable, when I git push I get a popup with the above title.
@codyopel gave me the tip to

```
unset SSH_ASKPASS
```

in my bashrc and that got rid of the popup for a few days, and then it came back.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8028
