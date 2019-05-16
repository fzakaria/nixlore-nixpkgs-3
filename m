From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser's Qt version is out of sync
Date: Thu, 16 May 2019 18:06:11 +0000
Message-ID: <61492.c493173249@nixpkgs.nixlore.dev>
In-Reply-To: <61492@nixpkgs.nixlore.dev>
References: <61492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61492#issuecomment-493173249
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I make a PR with q5.qtbase in explicit dependencies of qutebrowser?

No, and that will not help. I guess #54525 should be able to handle this general issue.
