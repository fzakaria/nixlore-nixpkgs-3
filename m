From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get list of all available packages?
Date: Sat, 24 Jun 2017 14:19:39 +0000
Message-ID: <26781.c310841302@nixpkgs.nixlore.dev>
In-Reply-To: <26781@nixpkgs.nixlore.dev>
References: <26781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26781#issuecomment-310841302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, correct.  That's controlled by `recurseForDervations` (false by default); typically set by `recurseIntoAttrs`.
