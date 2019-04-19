From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: concatImapStrings(Sep) should be renamed to concatImap1Strings(Sep)
Date: Fri, 19 Apr 2019 11:56:23 +0000
Message-ID: <59886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59886
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Imap implies zero based indexing.
A few scripts need to be updated but not many.

Maybe there can also be a new concatImapStrings(Sep) that is zero-based.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59886
