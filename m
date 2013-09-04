From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: split help/translation files into separate derivation
Date: Wed, 04 Sep 2013 14:31:03 +0000
Message-ID: <899.c23793669@nixpkgs.nixlore.dev>
In-Reply-To: <899@nixpkgs.nixlore.dev>
References: <899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/899#issuecomment-23793669
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility is to turn libreoffice into a multiple-output derivation, e.g. there could be a "nl" output for the Dutch l10n support. But then the problem is still how libreoffice will find it...
