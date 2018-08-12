From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next
Date: Sun, 12 Aug 2018 08:23:44 +0000
Message-ID: <44867.c412327062@nixpkgs.nixlore.dev>
In-Reply-To: <44867@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867#issuecomment-412327062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning: thanks, you've got the authorship.

@Ericson2314: these were caught as build-time errors, so that was still relatively nice.  Beware that some might not be detected this way, e.g. `wget` was simply trying to find `gnutls` instead, and it would probably just go on if it was available (by chance).  What about https://github.com/NixOS/nixpkgs/pull/44928 at least?
