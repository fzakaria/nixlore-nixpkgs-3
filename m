From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Tue, 08 Jan 2019 11:13:58 +0000
Message-ID: <52493.c452262517@nixpkgs.nixlore.dev>
In-Reply-To: <52493@nixpkgs.nixlore.dev>
References: <52493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52493#issuecomment-452262517
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, 2.9 is breaking PDF rendering (in e.g. mupdf-x11, Okular) for some PDFs, so this is kind of high-priority. 2.9.1 confirmed to fix.

Examples: https://i.imgur.com/PojSxTV.png
              https://i.imgur.com/Ztj35oq.png
