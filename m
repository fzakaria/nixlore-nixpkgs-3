From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override fontconfig
Date: Sat, 14 Jun 2014 09:59:35 +0000
Message-ID: <1827.c46083721@nixpkgs.nixlore.dev>
In-Reply-To: <1827@nixpkgs.nixlore.dev>
References: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-46083721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if not, then it might be best to do some kind of buildEnv on the two config trees and use that one.
