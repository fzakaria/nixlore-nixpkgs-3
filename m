From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use RFC 2119 convention to describe package naming convention
Date: Sun, 11 Nov 2018 09:48:33 +0000
Message-ID: <26513.r173691062@nixpkgs.nixlore.dev>
In-Reply-To: <26513@nixpkgs.nixlore.dev>
References: <26513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26513#pullrequestreview-173691062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To be clear, I don't have a strong opinion on the exact "formatting" of the key words.  As noted on some links, ALL-CAPS have some advantages like plain text representation (e.g. for clipboard), on the other hand they're not stylistically nice (not a significant issue for _short_ keywords).

I've seen [some docbook specs](https://docbook.org/specs/wd-docbook-simple-1.1b2.xml) using `<glossterm>` instead of `<emphasis>`, but that might be overly complicating and it now renders the same for me anyway.

Overall I'd be inclined to merge with the current style; in the "worst" case we just change it later.  Any objections?

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
