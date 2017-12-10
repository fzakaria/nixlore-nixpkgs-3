From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: rewrite requiredPythonModules to prevent stack overflows
Date: Sun, 10 Dec 2017 20:13:59 +0000
Message-ID: <32544.r82360865@nixpkgs.nixlore.dev>
In-Reply-To: <32544@nixpkgs.nixlore.dev>
References: <32544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32544#pullrequestreview-82360865
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is more performant than what we have now in master (and staging) with 40851a4, even after setuptools is marked as a python module.

Reviewed-by: orivej <orivej@users.noreply.github.com>
