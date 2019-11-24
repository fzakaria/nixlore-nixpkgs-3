From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tightvnc: add patches for CVE-2019-8287, CVE-2019-15678, CVE-2019-15679 & CVE-2019-15680
Date: Sun, 24 Nov 2019 16:25:19 +0000
Message-ID: <73970.c557904242@nixpkgs.nixlore.dev>
In-Reply-To: <73970@nixpkgs.nixlore.dev>
References: <73970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73970#issuecomment-557904242
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah - that would explain a few things - I assumed the package was slightly broken already (other binaries work), I hadn't thought to check for uncaught failures. I'll take a closer look at this.
