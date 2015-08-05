From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NAR_info_file_'xxx'_is_signed_by_unknown_key_=E2=80=98hydra.nix?= =?utf-8?q?os.org-1=E2=80=99;_ignoring?=
Date: Wed, 05 Aug 2015 19:25:01 +0000
Message-ID: <9129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9129
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my system to 8c6a2e3b5d291bfc08bb62a50772431e3a5f1854.

Trying to perform nixos-rebuild on this system gives many errors:

```
building Nix...                                                                                                                                                                               
building the system configuration...                                                                                                                                                          
download-from-binary-cache.pl: NAR info file ‘https://hydra.nixos.org/fnllqp1q22grns4jhy5lm3sq3jxcz8k6.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
download-from-binary-cache.pl: NAR info file ‘https://hydra.nixos.org/a9hwfazbbbbjcjm5p5661d4kb8b37hnw.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
download-from-binary-cache.pl: NAR info file ‘https://hydra.nixos.org/7cnmdrg84sl6bgggr80pac3xmmh38r8w.narinfo’ is signed by unknown key ‘hydra.nixos.org-1’; ignoring
```

and nix falls back to building everything from source.

On older system nixos-rebuild works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9129
