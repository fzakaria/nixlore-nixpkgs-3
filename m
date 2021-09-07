From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Tue, 07 Sep 2021 21:48:23 +0000
Message-ID: <81418.c914650683@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-914650683
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[OpenVAS](https://www.openvas.org/)  is a full-featured vulnerability scanner. Its capabilities include unauthenticated and authenticated testing, various high-level and low-level internet and industrial protocols, performance tuning for large-scale scans and a powerful internal programming language to implement any type of vulnerability test.

Elements of the OpenVAS eco-system:

- [x] pontos: https://github.com/NixOS/nixpkgs/pull/136941
- [ ] gsa
- [x] gvmd https://github.com/NixOS/nixpkgs/pull/303758
- [x] ospd-openvas #219766
- [x] ospd: https://github.com/NixOS/nixpkgs/pull/137034
- [x] gvm-libs: https://github.com/NixOS/nixpkgs/pull/137134
- [x] openvas-scanner: https://github.com/NixOS/nixpkgs/pull/303991
- [ ] openvas-smb https://github.com/NixOS/nixpkgs/pull/308588
- [x] python-gvm: https://github.com/NixOS/nixpkgs/pull/137031
- [x] gvm-tools: https://github.com/NixOS/nixpkgs/pull/137031
- [ ] ospd-netstat
- [ ] ospd-debsecan
- [x] notus-scanner: https://github.com/NixOS/nixpkgs/pull/137136
- [x] troubadix: https://github.com/NixOS/nixpkgs/pull/303993
- [ ] glue everything together
