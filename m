From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos: update binary folder pointer
Date: Tue, 03 Jul 2018 12:41:28 +0000
Message-ID: <42898.c402142410@nixpkgs.nixlore.dev>
In-Reply-To: <42898@nixpkgs.nixlore.dev>
References: <42898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42898#issuecomment-402142410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with:

```console
$ nix-build ./tests/krb5/default.nix
trace: warning: The option krb5.defaultRealm is deprecated, please use
krb5.libdefaults.default_realm.
trace: warning: The option krb5.domainRealm is deprecated, please use krb5.domain_realm.
trace: warning: The option krb5.kdc is deprecated, please pass a kdc attribute to a
realm in krb5.realms.
trace: warning: The option krb5.kerberosAdminServer is deprecated, please pass an
admin_server attribute to a realm in krb5.realms.
/nix/store/cj116myalba1g3wv55sjv9d68ilrq7jn-vm-test-run-krb5-with-deprecated-config
/nix/store/cyb3g5vzrgj5wxkr6mrnn3v4k9cqkxd2-vm-test-run-krb5-with-example-config
```
