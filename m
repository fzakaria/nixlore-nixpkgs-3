From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 09 Jul 2016 11:20:09 +0000
Message-ID: <12895.c231529413@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-231529413
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We think this is ready in principle. We're using these changes for months on our laptops and servers without problems.

Open tasks/questions:
- [x] Documentation needs to be updated (refers to old API)
- [ ] Is the API acceptable? `hardeningEnable`/`hardeningDisable` with list of flags
- [ ] More people should look over the shell-fu in the cc-wrapper hardening hook: https://github.com/NixOS/nixpkgs/blob/ae362973269320898b17bf8d002b36e7f7d4920c/pkgs/build-support/cc-wrapper/add-hardening

We are a bit unsure how to move this along because there wasn't a lot of feedback on the hardening changes themselves.
