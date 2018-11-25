From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Sun, 25 Nov 2018 11:11:28 +0000
Message-ID: <48817.c441432494@nixpkgs.nixlore.dev>
In-Reply-To: <48817@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#issuecomment-441432494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48817&attempt_id=adfdc8d1-d513-4ccf-b918-6338b9a08db8)

Attempted: python3Packages.sievelib, python2Packages.sievelib

Partial log (click to expand)
```
Test renamescript command simulation. ... ok
/nix/store/cy83grz2iz0bm72b0jmmi4b152fz7k9v-python3.7-sievelib-1.1.1
test_setactive (sievelib.tests.test_managesieve.ManageSieveTestCase)
Test setactive command. ... ok

----------------------------------------------------------------------
Ran 76 tests in 0.044s

/nix/store/p037vcf9i5r78ic7fghvn8nb2534rg4l-python2.7-sievelib-1.1.1
OK
```
