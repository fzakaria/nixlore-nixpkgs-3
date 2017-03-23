From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Thu, 23 Mar 2017 23:41:40 +0000
Message-ID: <24246.c288893133@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288893133
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel it should complete on c458d7cf94ebe181665511a7daaa3cb337a04bc4, does it not?

On current master/17.03 it does not complete, I didn't make it fail particularly gracefully -- it'll just look forever for SDDM to start (which it doesn't due to the QtQuick errors).

If you've fixed those errors, it's possible the OCR isn't matching the theme used on newer nixpkgs.  You can check this by [running the test manually](https://nixos.org/nixos/manual/#sec-running-nixos-tests).
