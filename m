From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace hfsprogs with darwin.hfs
Date: Wed, 02 May 2018 01:28:30 +0000
Message-ID: <39843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39843
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hfsprogs dates back to OS X 10.4, so it is potentially dangerous to ship with. Apple is not good at announcing what has changed in the HFS filesystem. It may not be as bad as I think - but it still seems like something that would be nice to update.

Apple still releases the source for hfs at https://opensource.apple.com/source/hfs/hfs-407.30.1/ with the tools found in hfsprogs. I haven't been able to get it to work - but still want to try to get it working.

See commits related to this:

- d0dcad3b91212179a27987ad17b1cbbfceb71a9a
- 6c182dd14dea6a68dd80e780c763b76dfceae0a2
- 4602e611fa0b6c1b35109a5e41f093d2f12a2fe1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39843
