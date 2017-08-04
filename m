From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Coq update
Date: Fri, 04 Aug 2017 17:13:59 +0000
Message-ID: <27918.c320303637@nixpkgs.nixlore.dev>
In-Reply-To: <27918@nixpkgs.nixlore.dev>
References: <27918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27918#issuecomment-320303637
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought I had tested this in a Docker image, but apparently that slipped through the cracks. For Linux, just changing back to 32-bit should be fine.

I'll add a commit doing that to this PR and I'll propose to pin the Coq version used by CompCert to 8.6 until the next release (which I just heard should be end of August).
