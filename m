From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 22
Date: Wed, 15 Feb 2017 13:36:23 +0000
Message-ID: <22826.c280012070@nixpkgs.nixlore.dev>
In-Reply-To: <22826@nixpkgs.nixlore.dev>
References: <22826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22826#issuecomment-280012070
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kopete issue is masking many vulnerable clients:

  - [ ] CVE-2017-5589: yaxim and Bruno (0.8.6 - 0.8.8; Android)
  - [ ] CVE-2017-5590: ChatSecure (3.2.0 - 4.0.0; only iOS) and Zom (all
versions up to 1.0.11; only iOS)
  - [ ] CVE-2017-5591: poezio (0.8 - 0.10)
  - [ ] CVE-2017-5592: profanity (0.4.7 - 0.5.0)
  - [ ] CVE-2017-5593: Psi+ (0.16.563.580 - 0.16.571.627)
  - [ ] CVE-2017-5602: jappix (1.0.0 to 1.1.6)
  - [ ] CVE-2017-5603: Jitsi (2.5.5061 - 2.9.5544)
  - [ ] CVE-2017-5604: mcabber (1.0.0 - 1.0.4)
  - [ ] CVE-2017-5605: Movim (0.8 - 0.10)
  - [ ] CVE-2017-5606: Xabber (only if manually enabled: 1.0.30, 1.0.30 VIP,
beta 1.0.3 - 1.0.74; Android)
  - [ ] CVE-2017-5858: Converse.js (0.8.0 - 1.0.6, 2.0.0 - 2.0.4)

(we may not have all these, but just in case.)
