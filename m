From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: init at 0.8.0
Date: Sun, 26 Jun 2016 10:39:17 +0000
Message-ID: <16500.c228594878@nixpkgs.nixlore.dev>
In-Reply-To: <16500@nixpkgs.nixlore.dev>
References: <16500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16500#issuecomment-228594878
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on all the listed platforms is not required. Typically, you'll do a sandboxed build and verify that basic functionality works on one platform and then infer whether it will work on other platforms from the features the software relies on.
