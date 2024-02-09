From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing licenses
Date: Fri, 09 Feb 2024 06:03:18 +0000
Message-ID: <43716.c1935381209@nixpkgs.nixlore.dev>
In-Reply-To: <43716@nixpkgs.nixlore.dev>
References: <43716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-1935381209
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I was rooting around opencascade-occt, I found this issue. SPDX doesn't have a license exception identifier for the OpenCASCADE exception, so I filed https://github.com/spdx/license-list-XML/issues/2389 to ask for one.

Assuming that's accepted, we should be able to update opencascade-occt and opencascade_oce to a custom license `LGPL-2.1-only-with-Opencascade-exception-1.0` :crossed_fingers:
