From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DNS over TLS wiki setup not working
Date: Sun, 02 Feb 2020 18:07:45 +0000
Message-ID: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I tried to setup DNS over TLS. I did exactly everything told in https://nixos.wiki/wiki/DNS_over_TLS.
But when I checked by going to `1.1.1.1/help`, I got a 'No' in the "DNS over TLS" section.

**To Reproduce**
Copy the configuration https://nixos.wiki/wiki/DNS_over_TLS verbatim except for the section "Manual Upstreams for Stubby."

**Expected behavior**
`1.1.1.1/help` should detect the DNS over TLS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79102
