From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 58.0.3029.110 -> 59.0.3071.86
Date: Thu, 15 Jun 2017 01:34:19 +0000
Message-ID: <26512.c308603628@nixpkgs.nixlore.dev>
In-Reply-To: <26512@nixpkgs.nixlore.dev>
References: <26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26512#issuecomment-308603628
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-chrome-stable` crashes whenever I try to save a PDF (e.g. go to http://www.pdf995.com/samples/pdf.pdf and press Ctrl+S). Are you sure that the other changes -- aside from just changing the upstream urls/shas -- are correct? I'll try to bisect when I get a chance.
