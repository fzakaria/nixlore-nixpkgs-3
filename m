From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix tests on some machines
Date: Tue, 07 May 2019 19:40:58 +0000
Message-ID: <61059.c490227328@nixpkgs.nixlore.dev>
In-Reply-To: <61059@nixpkgs.nixlore.dev>
References: <61059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61059#issuecomment-490227328
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on Darwin:
```shell
The following tests FAILED:
        130 - MFHDF_TEST-hdftest (SEGFAULT)
        134 - MFHDF_TEST-hdftest-shared (SEGFAULT)
        228 - HDP-dumpsds-18 (Failed)
        442 - NC_TEST-nctest (SEGFAULT)
```
