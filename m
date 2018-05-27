From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 16:12:25 +0000
Message-ID: <41118.c392344009@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392344009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=005ec233-b4d8-4d8a-9601-a2e27516a071)

Attempted: python3.pkgs.libversion, python2.pkgs.rubymarshal, python3.pkgs.rubymarshal

Partial log (click to expand)
```
test_cversion_compare_flag_p_is_patch (tests.test_cversion.TestLibVersion) ... ok
test_cversion_compare_no_flags (tests.test_cversion.TestLibVersion) ... ok

----------------------------------------------------------------------
Ran 8 tests in 0.003s

OK
/nix/store/8sy212qsi2mjdghlr81835rv9kif6wgc-python3.6-libversion-1.0.0
/nix/store/pkp4kd37k42rprf1hzzgpszhmmp95dqn-python2.7-rubymarshal-1.0.3
/nix/store/kpj1fw4wpj9m360h354xwf880pahzvzz-python3.6-rubymarshal-1.0.3
```
