From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: 2.3.0 -> 2.5.3
Date: Fri, 07 Jun 2019 19:26:20 +0000
Message-ID: <62239.r247268518@nixpkgs.nixlore.dev>
In-Reply-To: <62239@nixpkgs.nixlore.dev>
References: <62239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62239#pullrequestreview-247268518
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like `tesseract` is now needed in `checkInputs` for this to succeed.
