From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Sun, 15 Jul 2018 15:14:01 +0000
Message-ID: <43458.c405098398@nixpkgs.nixlore.dev>
In-Reply-To: <43458@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#issuecomment-405098398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43458&attempt_id=2bf9a1a3-f7b5-4cfd-99be-c3f6677a1d14)

Attempted: python2Packages.aws-adfs, python3Packages.aws-adfs

Partial log (click to expand)
```
test/test_authenticator.py .....                                         [ 56%]
test/test_click_parses_command_line_arguments.py .                       [ 60%]
test/test_config_preparation.py ..                                       [ 66%]
test/test_fetch_html_encoded_roles.py ..                                 [ 73%]
test/test_role_chooser.py .......                                        [ 96%]
test/test_version.py .                                                   [100%]

========================== 30 passed in 0.60 seconds ===========================
/nix/store/s5yf2aajy9dwwv15zmjzqb415i969w9j-python2.7-aws-adfs-0.12.0
/nix/store/lhflrjdiyj5klkwrwbxwzvx8y72gp441-python3.6-aws-adfs-0.12.0
```
