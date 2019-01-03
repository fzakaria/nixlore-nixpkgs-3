From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 3.1.11 -> 3.1.12
Date: Thu, 03 Jan 2019 08:36:12 +0000
Message-ID: <52833.c451081221@nixpkgs.nixlore.dev>
In-Reply-To: <52833@nixpkgs.nixlore.dev>
References: <52833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52833#issuecomment-451081221
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://netatalk.sourceforge.net/3.1/ReleaseNotes3.1.12.html
> Please update to this latest release as soon as possible as this releases fixes an major security issue (CVE-2018-1160)

\-

https://nvd.nist.gov/vuln/detail/CVE-2018-1160
> Netatalk before 3.1.12 is vulnerable to an out of bounds write in dsi_opensess.c. This is due to lack of bounds checking on attacker controlled data. A remote unauthenticated attacker can leverage this vulnerability to achieve arbitrary code execution.
