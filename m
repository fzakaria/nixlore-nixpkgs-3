From: "tomjridge" <tomjridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice spellcheck gb uk
Date: Tue, 16 Feb 2016 18:06:07 +0000
Message-ID: <13046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13046
X-GitHub-Login: tomjridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the UK. Installing libreoffice, spellcheck is not working. If I switch to USA language, spellcheck works. Possibly something to do with hunspell missing dictionaries? Any advice?

I tried all the usual things: installing hunspell into my profile; installing hunspell dictionaries into my profile etc. Couldn't get anything to work.

Uninstalled, installed ubuntu libreoffice via apt. Same problem. Finally, installed myspell-en-gb via apt, and spellcheck works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13046
