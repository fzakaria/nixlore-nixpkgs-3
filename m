From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Fri, 13 Jul 2018 03:00:11 +0000
Message-ID: <43458.c404711391@nixpkgs.nixlore.dev>
In-Reply-To: <43458@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#issuecomment-404711391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43458&attempt_id=59eab90e-5748-4477-8f67-ea8dd8fa4b82)

Attempted: python2Packages.aws-adfs, python3Packages.aws-adfs

Partial log (click to expand)
```
test/test_authenticator.py .....                                         [ 56%]
test/test_click_parses_command_line_arguments.py .                       [ 60%]
test/test_config_preparation.py ..                                       [ 66%]
test/test_fetch_html_encoded_roles.py ..                                 [ 73%]
test/test_role_chooser.py .......                                        [ 96%]
test/test_version.py .                                                   [100%]

========================== 30 passed in 2.14 seconds ===========================
/nix/store/49nnj6p14h1xp150y3n1gzh52s7z2kwz-python2.7-aws-adfs-0.12.0
/nix/store/w0yx860l9vs93j1n5bs3935k08pqpqb2-python3.6-aws-adfs-0.12.0
```
