From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python: update packages
Date: Mon, 14 Dec 2015 16:42:06 +0000
Message-ID: <11711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11711
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pandas, blaze and odo work fine after these changes. 

I haven't tested yet the impact of the sqlalchemy update; I highly doubt it would break anything considering it is a [maintenance release](http://www.sqlalchemy.org/blog/2015/12/11/sqlalchemy-1.0.10-released/) (though it has a new feature).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11711
base-commit: 9688c39709d3113bcc6c34e89a55f7663cc108bf
