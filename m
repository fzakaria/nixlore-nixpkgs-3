From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Tue, 27 Sep 2016 16:05:56 +0000
Message-ID: <18928.c249912627@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#issuecomment-249912627
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, the `ghostscript` package provides fonts, so should it be included in the `fonts` set?

Perhaps the `fonts` set should only contain packages where the name of the package is the name of a font family (in which case a few of these should be moved out). In that case I don't think there would be any room for ambiguity about where something goes. Ghostscript isn't a font, so it doesn't go in the fonts set.
