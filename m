From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 22 Sep 2021 13:22:40 +0000
Message-ID: <81418.c924926799@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-924926799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Faraday](https://github.com/infobyte/faraday)

Parts of the Faraday eco-system:

- [x] faraday-cli: https://github.com/NixOS/nixpkgs/pull/138944
- [x] faraday-agent-parameters-types: https://github.com/NixOS/nixpkgs/pull/138948
- [x] faraday-plugins: https://github.com/NixOS/nixpkgs/pull/138944
- [x] faraday-agent-dispatcher: #154622
  - [x] python-owasp-zap-v2.4: #139353
  - [x] python-gvm: https://github.com/NixOS/nixpkgs/pull/137031
  - [x] syslog-rfc5424-formatter: https://github.com/NixOS/nixpkgs/pull/138950
- [ ] faraday (faradaysec):
  - [x] apispec-webframeworks: https://github.com/NixOS/nixpkgs/pull/237201
  - [x] filedepot: https://github.com/NixOS/nixpkgs/pull/237204
  - [ ] filteralchemy-fork:
  - [ ] flask-classful: doesn't with with latest `werkzeug` release at the moment
  - [ ] flask-kvsession-fork: 
  - [ ] flask-mail:
  - [x] simplekv: https://github.com/NixOS/nixpkgs/pull/237203
