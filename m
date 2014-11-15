From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Improve printing experience and update related packages
Date: Sat, 15 Nov 2014 12:37:25 +0000
Message-ID: <4857.c63170873@nixpkgs.nixlore.dev>
In-Reply-To: <4857@nixpkgs.nixlore.dev>
References: <4857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4857#issuecomment-63170873
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't work with new cups, so we need either to revert the whole CUPS update (I'm checking now if it works at all, most likely not), or, if it works, leave it as is (pdf_filter is abandoned anyway) and find some other project/solution which would work for PDFs.
