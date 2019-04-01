From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insecure nokogiri and sanitize gem versions
Date: Mon, 01 Apr 2019 20:18:52 +0000
Message-ID: <58709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58709
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some of our packages use vulnerable versions of nokogiri and sanitize.

CCing maintainters.

 - [x] html-proofer by @primeos (nokogiri)
 - [ ] mikutter by @midchildan  (nokogiri)
 - [x] gollum by @jgillich and @primeos  (nokogiri, sanitize)
 - [ ] pt by @ebzzry (nokogiri)

Patches for this should probably go to master, 19.03, and 18.09 depending on when they land. Some of them have not been updated / touched in quite a long time -- so maybe a thing to do is mark them vulnerable and then eventually remove them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58709
