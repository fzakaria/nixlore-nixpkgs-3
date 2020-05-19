From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update Electron 6,7,8
Date: Tue, 19 May 2020 13:13:02 +0000
Message-ID: <86237.c630808202@nixpkgs.nixlore.dev>
In-Reply-To: <86237@nixpkgs.nixlore.dev>
References: <86237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86237#issuecomment-630808202
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 3 releases have CVE fixes in them. Please let's get this merged ASAP, so we can backport this to stable.

Security: backported fix for CVE-2020-6457: Use after free in speech recognizer.
Security: backported fix for CVE-2020-6458: Out of bounds read and write in PDFium.
Security: backported fix for CVE-2020-6459: Use after free in payments.
Security: backported fix for CVE-2020-6460: Insufficient data validation in URL formatting.
Security: backported fix for CVE-2020-6461: use-after-free in storage.
Security: backported fix for CVE-2020-6462: Use after free in task scheduling.
Security: backported fix for CVE-2020-6463: use-after-free in Angle.
Security: backported fix for CVE-2020-6464: Type confusion in blink.
Security: backported fix for CVE-2020-6831: Stack buffer overflow in SCTP.
