From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update openssl before release
Date: Tue, 08 Mar 2016 20:44:38 +0000
Message-ID: <13770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13770
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently read this blog post https://www.openssl.org/blog/blog/2016/03/01/an-openssl-users-guide-to-drown/ . Apparently nixos openssl allows SSLv2 (debian has removed it since 2011: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=589706) . 

Release notes from 1.0.1r to 1.0.1s: https://www.openssl.org/news/openssl-1.0.1-notes.html

I hope nobody in this world has SSLv2 enabled in its servers, but perhaps we should consider upgrading to the new openssl.

cc @domenkozar @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13770
