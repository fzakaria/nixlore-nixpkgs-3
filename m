From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Thu, 02 Nov 2017 08:32:03 +0000
Message-ID: <31097.c341350883@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341350883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK nvidia's libGL isn't supposed to have or request `swrast_dri`.  That's what mesa does as a last-resort driver.
