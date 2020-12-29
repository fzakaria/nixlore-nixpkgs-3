From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable OCR for ccextractor
Date: Tue, 29 Dec 2020 02:58:21 +0000
Message-ID: <76534.c751928884@nixpkgs.nixlore.dev>
In-Reply-To: <76534@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534#issuecomment-751928884
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, however, there's a problem, ccextractor, is unable to locate the tesseract data. https://github.com/CCExtractor/ccextractor/pull/1170 would fix it. But unfortunately it was rejected.
