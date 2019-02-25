From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab not working
Date: Mon, 25 Feb 2019 14:41:42 +0000
Message-ID: <56350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56350
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

can't access gitlab on port 8080, says

This site can’t be reached
localhost refused to connect.

### Steps to reproduce

  services.gitlab.enable = true;
  services.gitlab.databasePassword = "insecure";
  services.gitlab.secrets.db = "insecure";
  services.gitlab.secrets.otp = "insecureinsecureinsecureinsecureinsecure";
  services.gitlab.secrets.secret = "insecureinsecureinsecureinsecureinsecure";
  services.gitlab.initialRootPassword = "insecure";
  services.gitlab.secrets.jws = "
-----BEGIN RSA PRIVATE KEY-----
MIIEowIBAAKCAQEAn9Az/4nzBeAc1evJxo5TwNXq9frp2yeYAxLh7OSnym/93h6A
rR6ZcjdFounDzFpH/CSL2jHDRBVqCvSYShzTZovbIWsd/YcghwZqpgTFb7UgKq1I
qTJcETrj8cPRZpQoFQIzfJq0DOpqJlh/2e2RT/9mUof2U6xh+uz0nFZhGKe1L1K8
qfVE6fhUeJBLEa1INFoI28c3vWFuMLC7g491s/+F1NgqYb3FtH78ihM2vCsH8ROj
QYf8I9ojmG7zA7W96HFVT1sx4Hhc3O9vVbypMRL0bhBvXqYyxauHJJxREMhZxPe5
uZ2zvgnrVeVf1NKbUp0tjIXrmJOMipt1hdQ0NwIDAQABAoIBAQCHlEu43CB3eJUe
CwZIU9DMBO9rtW2WRjXZTbirj6SlwnL+cKQ7unz1f9ytBGLeyCzPxXV8K8F7zisD
llRoc6IJGldSN5zezDeVNaVeqSeSyHe8nPvKxvWCjJJ7NeQ9gS2r/Q0PBfQADRL2
6xe0G66uzn7RP5WDkPgit8oho8qF7dI+9E3hJYjRqe3KLNmGfrMsrRzfTeqkK/lh
/kfPXw+NWhiRk9+4wuzJ5A/W8EdUw8K5SMzEiDY5M0HU87gRT7bpZZMdrGIXaC9Q
PXpbk3HAAzZ4VTuS0FULe42HL1Pd8Ncp17aHRxiTlJoAegmMBxkARmLXA5Nw2nt/
BSJvbxtBAoGBAMqq6DuSkuudMALNpQ7Gg5VTEdD58KOaqadVfSclt/VlCyVnebS0
ZSPL6TFsC3aSI/plUIMQSYQAA8a+DJSYMOdh9iSF+wBi+UOqGLocClvTb2CbuQUG
CIIsqVC68N6vocmi98eEXcOYMFnIfRpH8ciP3ySanbw3YCMt/RcTP65XAoGBAMne
VTNSKqilib4+VvA7YMJ6XP2l/uwy7oZvrlyDH8zCCd/+XTS18ujXFHPWGF8MSF+P
Lk1XcTTQBEOJgDbmeczbBmNvEm0U0ZxNY31BCWzW33uo6/HOr+C7oYeBtJFgBPDz
cytlCmFgScCH29xEDCaKZ9zytMsUgEfIwTCeDD0hAoGACApPvE1MVtydkv7llXh6
r+njww6nZVY1dNYHaQ4uBiZEEu/P/ENL3+evEK7gpYuWsdBjKU/0GrCFddUEWsDO
798LDNfj5VgH249b+8YxAwOYX5TN+k0K+V8cOH+yHqOJH56/hcLSlXfsMyOpEunX
xcUvbRxVNapcvgiNCeVRmXECgYB2fjha0J9TsR+ieStFBkWswnC1PuvdL6RNa17Y
1OskoL11KvUBDNBSFnXd7M0PdcFBvmT6Zxp/Wp82GY8WKsFSGzqrwTX6q57Cdbax
fiyPI625A5XDsYQRkXGmfd9E+izMVsrCrSOjtwZzqgvHRnYvZUzEJ/8xuY33FQM5
i3w5oQKBgARU6GacQvN/OTu+6GGL0t5LdY64rnGEnUrCiqMh5wtad3i5pk8qPJfT
BVJE84beeWHUl4V3/hIl6Cb48s/KPAfKRsI+6sVjte8o2yRadUr8ovXvFVzpLcPz
cP0/Xa9VRD0THgneeHprKqflbfdMEChn1sow+cuRtF8++aRVXgfq
-----END RSA PRIVATE KEY-----
";


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 19.03pre170287.19eedaf867d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre170287.19eedaf867d"`
 - channels(lc): `"nixos-19.03pre170287.19eedaf867d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56350
