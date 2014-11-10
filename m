From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strongswan needs libgcc_s.so.1
Date: Mon, 10 Nov 2014 21:35:16 +0000
Message-ID: <4925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4925
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# swanctl --help
strongSwan 5.2.0 swanctl
loaded plugins: aes des rc2 sha1 sha2 md5 random nonce x509 revocation constraints pubkey pkcs1 pkcs7 pkcs8 pkcs12 pgp dnskey sshkey pem fips-prf gmp xcbc cmac hmac
usage:
  swanctl --initiate   (-i)  initiate a connection
  swanctl --terminate  (-t)  terminate a connection
  swanctl --uninstall  (-u)  uninstall a trap or shunt policy
  swanctl --install    (-p)  install a trap or shunt policy
  swanctl --list-sas   (-l)  list currently active IKE_SAs
  swanctl --list-pols  (-P)  list currently installed policies
  swanctl --list-conns (-L)  list loaded configurations
  swanctl --list-certs (-x)  list stored certificates
  swanctl --list-pools (-A)  list loaded pool configurations
  swanctl --load-conns (-c)  (re-)load connection configuration
  swanctl --load-creds (-s)  (re-)load credentials
  swanctl --load-pools (-a)  (re-)load pool configuration
  swanctl --log        (-T)  trace logging output
  swanctl --version    (-v)  show version information
  swanctl --stats      (-S)  show daemon stats information
  swanctl --help       (-h)  show usage information
libgcc_s.so.1 must be installed for pthread_cancel to work
Aborted (core dumped)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4925
