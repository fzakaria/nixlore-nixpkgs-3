From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 12:05:06 +0000
Message-ID: <35680.c368852441@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368852441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=881db2fa-64b0-4efe-bd3c-d49d211b153d)

Partial log (click to expand)
```
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 27.51 seconds ==========================
/nix/store/3mgvns3c6bwsl6sdm388xa0y92c5bwlp-awscli-1.14.47
/nix/store/njmjqlfmf2ir9c3nx58n5macdqrcj821-homeassistant-0.63.3
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14
/nix/store/7x40hnq2n6rfjlwg0af1ryyncdixc0gj-yq-2.4.1
```
