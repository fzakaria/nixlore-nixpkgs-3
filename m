From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-all-the-icons-fonts: 3.1.1 -> 3.2.0
Date: Sun, 17 Mar 2019 14:55:16 +0000
Message-ID: <57644.c473673274@nixpkgs.nixlore.dev>
In-Reply-To: <57644@nixpkgs.nixlore.dev>
References: <57644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57644#issuecomment-473673274
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now only the version number is updated but the sha256 remains unchanged. Is this correct?

It happens that only the fonts are installed in this derivation, and it looks like they have not been changed from the prior version. The emacs part is installed by other means.

I would update only to keep the version number up to date.
