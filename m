From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cacert` package does not provide the CAcert root certificate
Date: Mon, 30 Dec 2013 16:24:19 +0000
Message-ID: <1429.c31353508@nixpkgs.nixlore.dev>
In-Reply-To: <1429@nixpkgs.nixlore.dev>
References: <1429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1429#issuecomment-31353508
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certificates are automatically extracted from the Firefox source tree (http://mxr.mozilla.org/mozilla-central/source/security/nss/lib/ckfw/builtins/certdata.txt?raw=1) using the mk-ca-bundle.pl utility in the curl source tree.

There is little advantage to using https over http in fetchurl calls.
