From: "tlotze" <tlotze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build cmus with opus
Date: Tue, 21 Feb 2017 16:35:10 +0000
Message-ID: <23051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23051
X-GitHub-Login: tlotze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression for cmus currently says (and has been saying so for more than a year)

```
# can't make these work, something is broken
[...]
#, opusSupport ? true, opusfile ? null
```

Opus support would be really interesting so maybe whatever was broken in the past works now, or there is some way to fix it? At any rate, this should be looked into again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23051
