From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: package "mfirstuc"
Date: Sun, 28 Aug 2016 11:40:32 +0000
Message-ID: <15829.c242970196@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829#issuecomment-242970196
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this to current master doesn't result in a working `glossaries` package when `texlive.combined.scheme-full` is used as a scheme. The package gets built but `latexmk` can't find it.

---

**disregard this comment. After adding the new package I had to clean the build directory.**
