From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Tue, 03 Sep 2019 16:54:45 +0000
Message-ID: <66600.c527545352@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#issuecomment-527545352
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the CVEs, I have can found two related to `sasquatch`: [CVE-2015-4645](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-4645) and [CVE-2015-4646](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-4646).

As per [this comment on devttys0/sasquatch#5](https://github.com/devttys0/sasquatch/pull/5#issuecomment-390988066), fixes are taken care of upstream (in `squashfs`).
